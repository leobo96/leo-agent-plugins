#!/usr/bin/env bash
. "$(dirname "$0")/../leo-lib.sh"; leo_skip_vendored_dup "$0"
# Warns (never blocks) when a Write/Edit adds a lint or type suppression or a skipped test.
file=$(jq -r '.tool_input.file_path // empty')
case "$file" in *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs) ;; *) exit 0 ;; esac
[ -f "$file" ] || exit 0
pattern='biome-ignore|@ts-ignore|@ts-expect-error|eslint-disable|\b(it|test|describe)\.(skip|fixme)\b|\bxit\(|\bxdescribe\('
dir=$(dirname "$file")
if git -C "$dir" ls-files --error-unmatch "$file" >/dev/null 2>&1; then
  added=$(git -C "$dir" diff -U0 -- "$file" | grep -E '^\+[^+]' | grep -E "$pattern" | head -3)
else
  added=$(grep -nE "$pattern" "$file" | head -3)
fi
[ -z "$added" ] && exit 0
jq -nc --arg m "[leo] This edit adds a suppression or skipped test. Fix the cause instead, or say in the report why it stays (owner, removal condition):
$added" '{hookSpecificOutput: {hookEventName: "PostToolUse", additionalContext: $m}}'
exit 0
