#!/usr/bin/env bash
. "$(dirname "$0")/../leo-lib.sh"; leo_skip_vendored_dup "$0"
# SessionStart hook: injects rules/leo-constitution.md as always-loaded context.
CORE="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/../.." && pwd)}/rules/leo-constitution.md"
MAP="$(dirname "$CORE")/leo-harness-mapping.md"
[[ -f "$CORE" ]] || exit 0
MAP_TEXT=""
if [[ -f "$MAP" ]]; then
  MAP_TEXT=$(cat "$MAP")
  shopt -u patsub_replacement 2>/dev/null # bash 5.2 would expand an & in a value to the matched text
  # Each default is matched with its capability word, so a value that contains another default is never rewritten.
  value=$(leo_repo_command "Ask-user tool") && MAP_TEXT=${MAP_TEXT//"is the AskUserQuestion tool"/"is the $value tool"}
  value=$(leo_repo_command "Cheap model") && MAP_TEXT=${MAP_TEXT//'`cheap` is haiku'/"\`cheap\` is $value"}
  value=$(leo_repo_command "Standard model") && MAP_TEXT=${MAP_TEXT//'`standard` is sonnet'/"\`standard\` is $value"}
  value=$(leo_repo_command "Strong model") && MAP_TEXT=${MAP_TEXT//'`strong` is opus'/"\`strong\` is $value"}
fi
{ cat "$CORE"; [[ -n "$MAP_TEXT" ]] && printf '\n%s\n' "$MAP_TEXT"; } | jq -Rs '{hookSpecificOutput:{hookEventName:"SessionStart",additionalContext:.}}'
