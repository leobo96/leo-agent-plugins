#!/usr/bin/env bash
. "$(dirname "$0")/../leo-lib.sh"; leo_skip_vendored_dup "$0"; leo_require_jq
# Worktrees hold huge node_modules; a foreground recursive delete times out. Require the background form (a segment ending in &).
cmd=$(leo_hook_command "$(cat)")
rm_re='(^|[[:space:]])(sudo +)?(/[^ ]*/)?rm +([^;&|]* )?(-[a-zA-Z]*[rR][a-zA-Z]*|--recursive)( |$)'
find_re='(^|[[:space:]])(/[^ ]*/)?find +.*(-delete|-exec +rm)'
while IFS= read -r line; do
  case "$line" in *worktrees*) ;; *) continue ;; esac
  case "$line" in *"&") continue ;; esac
  if printf '%s' "${line%[;&|]}" | grep -Eq "$rm_re|$find_re"; then
    echo "[leo] Blocked: foreground recursive delete on a worktree path. Run it in the background (>/dev/null 2>&1 &) and verify with test -d." >&2
    exit 2
  fi
done < <(leo_cmd_segments "$(leo_cmd_norm "$cmd")")
exit 0
