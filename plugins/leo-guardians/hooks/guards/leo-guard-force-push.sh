#!/usr/bin/env bash
# Blocks force-push, mirror-push or deletion of the repo's long-lived branches (Base/Integration/Release branch keys, plus main/master) and --no-verify (or commit -n) on commit/push (skips the type-check hook).
# A push whose target cannot be resolved (a variable or command substitution) asks instead of blocking.
. "$(dirname "$0")/../leo-lib.sh"; leo_skip_vendored_dup "$0"; leo_require_jq
input=$(cat)
cmd=$(leo_hook_command "$input")
cwd=$(leo_hook_cwd "$input")
git_re='git( +(-C +[^ ]+|-c +[^ ]+|--[a-z-]+(=[^ ]+)?))*'
asked=""

block() {
  echo "[leo] Blocked: $1" >&2
  exit 2
}

# Resolves what a refspec writes to: the destination of src:dst, the branch for HEAD or a bare name.
refspec_target() {
  local ref="${1#+}" dir="$2"
  [ "$ref" = "HEAD" ] && ref=$(git -C "$dir" branch --show-current 2>/dev/null)
  ref="${ref##*:}"
  printf '%s' "${ref#refs/heads/}"
}

# check_push "<segment>": blocks a protected target, notes an unresolvable one.
check_push() {
  local line="$1" args forced deleting dir protected tok skip=0 ref target
  local positional=() refs=()
  printf '%s' "$line" | grep -Eq "${git_re} +push( |$)" || return 0
  args=" $(printf '%s' "$line" | sed -E "s/.*${git_re} +push//")"
  forced=$(printf '%s' "$args" | grep -Eq '( --force| --mirror| -[a-zA-Z]*f[a-zA-Z]*( |$)| --force-if-includes|( |:)\+[^ ])' && echo y)
  deleting=$(printf '%s' "$args" | grep -Eq '( --delete| -[a-zA-Z]*d[a-zA-Z]*( |$)| :[^ ])' && echo y)
  [ -z "$forced$deleting" ] && return 0
  printf '%s' "$args" | grep -Eq ' --mirror( |$)' && block "git push --mirror overwrites and deletes remote branches."

  dir=$(printf '%s' "$line" | sed -nE 's/.*git +-C +([^ ]+).*/\1/p')
  dir="${dir:-${cwd:-.}}"
  protected=$(leo_protected_branches "$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null || printf .)")

  set -f
  for tok in $args; do
    if [ $skip -eq 1 ]; then skip=0; continue; fi
    case "$tok" in
      -o|--push-option|--repo|--receive-pack|--exec) skip=1 ;;
      -*) ;;
      *) positional+=("$tok") ;;
    esac
  done
  set +f

  # First positional is the remote; with no refspec after it git pushes the current branch.
  if [ "${#positional[@]}" -le 1 ]; then
    refs=(HEAD)
  else
    refs=("${positional[@]:1}")
  fi
  for ref in "${refs[@]}"; do
    case "$ref" in
      *'$'*|*'`'*|*'('*) asked="a force or delete push whose target is a variable or substitution ($ref): confirm it is not a protected branch."; continue ;;
    esac
    target=$(refspec_target "$ref" "$dir")
    printf '%s' "$target" | grep -Eqx "$protected" && block "force-push or delete of a protected branch ($target)."
  done
}

norm=$(leo_cmd_norm "$cmd")
# --no-verify and commit -n: looked for outside quoted strings, so a commit message that mentions them passes.
while IFS= read -r line; do
  line="${line%[;&|]}"
  if printf '%s' "$line" | grep -Eq "${git_re} +(commit|push)( [^;&|]*)? --no-verify( |$)" \
    || printf '%s' "$line" | grep -Eq "${git_re} +commit( [^;&|]*)? -[a-zA-Z]*n[a-zA-Z]*( |$)"; then
    block "--no-verify (commit -n) skips the pre-push type check. Fix the failure instead."
  fi
done < <(leo_cmd_segments "$norm")

# Pushes: scanned twice, once with quoted strings dropped and once with quote characters turned into spaces, so
# a push inside bash -c "..." is seen.
for view in "$norm" "$(printf '%s' "$cmd" | tr "\"'" '  ')"; do
  while IFS= read -r line; do
    check_push "${line%[;&|]}"
  done < <(leo_cmd_segments "$view")
done

if [ -n "$asked" ]; then
  jq -nc --arg r "[leo] $asked" '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "ask", permissionDecisionReason: $r}}'
fi
exit 0
