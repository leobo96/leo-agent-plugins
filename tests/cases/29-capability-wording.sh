# sourced by tests/run.sh; uses its helpers and variables
echo "== capability wording (no Claude-only tool or model names in skill text)"
ALLOW="$SRC/tests/allowlist-claude-terms.txt"
TERMS='AskUserQuestion|\bhaiku\b|\bsonnet\b|\bopus\b|mcp__'
found=$(grep -rnE "$TERMS" "$SRC/plugins" "$SRC/scripts" 2>/dev/null | grep -vE '/evals/|/tests/' | grep -vE ':[0-9]+:(tools|model|allowed-tools):' | cut -d: -f1 | sed "s|$SRC/||" | sort -u)
allowed=$(grep -vE '^(#|$)' "$ALLOW" 2>/dev/null | sort -u)
check "no file outside the allowlist names a Claude-only tool or model" "$(comm -23 <(printf '%s\n' "$found") <(printf '%s\n' "$allowed") | grep -v '^$' | tr '\n' ' ')" ""
check "every allowlist entry still needs its exception" "$(comm -13 <(printf '%s\n' "$found") <(printf '%s\n' "$allowed") | grep -v '^$' | tr '\n' ' ')" ""
core=$(bash "$ROOT/hooks/guards/leo-load-core.sh" </dev/null | jq -r '.hookSpecificOutput.additionalContext')
for term in AskUserQuestion haiku sonnet opus; do
  check "SessionStart context maps the capability words to $term" "$(grep -c "$term" <<<"$core" | awk '{print ($1>0) ? "yes" : "no"}')" "yes"
done
check "the mapping doc has a Claude Code column" "$(grep -c 'Claude Code' "$SRC/docs/raw_sources/harness-mapping.md" 2>/dev/null | awk '{print ($1>0) ? "yes" : "no"}')" "yes"
