#!/usr/bin/env bash
. "$(dirname "$0")/../leo-lib.sh"; leo_skip_vendored_dup "$0"
# SessionStart hook: injects rules/leo-constitution.md as always-loaded context.
CORE="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/../.." && pwd)}/rules/leo-constitution.md"
MAP="$(dirname "$CORE")/leo-harness-mapping.md"
[[ -f "$CORE" ]] || exit 0
{ cat "$CORE"; [[ -f "$MAP" ]] && { echo; cat "$MAP"; }; } | jq -Rs '{hookSpecificOutput:{hookEventName:"SessionStart",additionalContext:.}}'
