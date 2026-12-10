#!/bin/bash
# Blocks `gh pr merge` while the PR's CI checks are pending or failing.
# `# skip-ci-gate` in the command turns the block into a question for the developer (the agent cannot grant it to itself).
# A gh failure that is not a CI result (auth, network, gh missing) also asks, so the gate never fails open silently.
. "$(dirname "$0")/../leo-lib.sh"; leo_skip_vendored_dup "$0"; leo_require_jq
input=$(cat)
cmd=$(leo_hook_command "$input")
cwd=$(leo_hook_cwd "$input")
case "$cmd" in
  *"gh pr merge"*) ;;
  *) exit 0 ;;
esac
ask() {
  jq -nc --arg r "$1" '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"ask",permissionDecisionReason:$r}}'
  exit 0
}
# --auto counts only as a real flag: not inside a quoted string and not in a trailing comment.
case " $(leo_cmd_norm "$cmd" | sed 's/#.*//') " in
  *" --auto "*) exit 0 ;;
esac
case "$cmd" in
  *"skip-ci-gate"*) ask "[leo] This merge skips the CI gate (skip-ci-gate). Confirm the developer asked to skip CI." ;;
esac
# A leading `cd <dir> &&` changes the repo the merge runs in.
lead=$(printf '%s' "$cmd" | sed -nE 's/^ *cd +([^ ;&|]+) *(&&|;).*/\1/p')
[ -n "$lead" ] && [ -d "$lead" ] && cwd="$lead"
[ -n "$cwd" ] && [ -d "$cwd" ] && cd "$cwd"

# The PR selector is the first non-flag token after "merge"; none means the current branch's PR.
# Flags that take a separate value consume it, so `--body x 123` still finds 123.
selector=""
skip=0
inquote=""
set -f
for tok in $(printf '%s\n' "$cmd" | sed -E 's/.*gh pr merge//; s/[;&|#].*//'); do
  if [ -n "$inquote" ]; then # inside a quoted value that contained spaces
    case "$tok" in *"$inquote") inquote="" ;; esac
    continue
  fi
  for q in '"' "'"; do # an odd number of quote chars means the value spans several tokens
    n=$(printf '%s' "$tok" | tr -cd "$q" | wc -c)
    [ $((n % 2)) -eq 1 ] && inquote="$q"
  done
  if [ $skip -eq 1 ]; then skip=0; continue; fi
  case "$tok" in
    --body|-b|--subject|-t|--match-head-commit|--body-file|-F|-R|--repo) skip=1 ;;
    -*) ;;
    *) selector="$tok"; break ;;
  esac
done
set +f
repo=$(printf '%s\n' "$cmd" | sed -nE 's/.*(-R|--repo)[ =]([^ ]+).*/\2/p')

out=$(gh pr checks $selector ${repo:+-R "$repo"} 2>&1)
code=$?
[ $code -eq 0 ] && exit 0
printf '%s' "$out" | grep -q "no checks reported" && exit 0

case $code in
  8) state="still PENDING" ;;
  1) printf '%s\n' "$out" | grep -qE '\bfail\b' || ask "[leo] Could not read the PR's CI status before merging: $(printf '%s' "$out" | head -2 | tr '\n' ' ')" ; state="FAILING" ;;
  *) ask "[leo] Could not read the PR's CI status before merging (gh exit $code): $(printf '%s' "$out" | head -2 | tr '\n' ' ')" ;;
esac
summary=$(printf '%s\n' "$out" | grep -vE '\bpass\b|\bskipping\b' | head -8)
jq -nc --arg s "$state" --arg d "$summary" '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"deny",permissionDecisionReason:("[leo] CI checks are " + $s + " — wait for them (`gh pr checks <n> --watch`) before merging. Only if the developer explicitly said to skip CI, re-run with `# skip-ci-gate` appended.\n" + $d)}}'
exit 0
