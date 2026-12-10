#!/usr/bin/env bash
. "$(dirname "$0")/../leo-lib.sh"; leo_skip_vendored_dup "$0"; leo_require_jq
# Blocks blanket staging and git stash (206-file mis-push, lost untracked files). Quoted strings (commit messages) are ignored.
cmd=$(leo_hook_command "$(cat)")
git_re='git( +(-C +[^ ]+|-c +[^ ]+|--[a-z-]+(=[^ ]+)?))*'
while IFS= read -r line; do
  line="${line%[;&|]}"
  if printf '%s' "$line" | grep -Eq "${git_re} +add( |$)"; then
    blanket=""
    set -f
    for tok in $(printf '%s' "$line" | sed -E "s/.*${git_re} +add//"); do
      case "$tok" in
        --all|--update) blanket=y ;;
        --*) ;;
        -*) printf '%s' "$tok" | grep -Eq '^-[a-zA-Z]*[Au]' && blanket=y ;;
        .|./|'*'|:/|':(top)'*) blanket=y ;;
      esac
    done
    set +f
    if [ -n "$blanket" ]; then
      echo "[leo] Blocked: blanket 'git add' (-A / -u / . / *). Stage explicit paths only." >&2
      exit 2
    fi
  fi
  if printf '%s' "$line" | grep -Eq "${git_re} +stash( +(push|pop|apply|drop|clear|save|-u|--include-untracked)|( |$))" \
    && ! printf '%s' "$line" | grep -Eq "${git_re} +stash +(list|show)"; then
    echo "[leo] Blocked: 'git stash'. Use a temp 'git worktree add' instead." >&2
    exit 2
  fi
done < <(leo_cmd_segments "$(leo_cmd_norm "$cmd")")
exit 0
