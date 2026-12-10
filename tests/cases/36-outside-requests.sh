# sourced by tests/run.sh; uses its helpers and variables
echo "== outside requests: only the orchestrator calls adapters; roles hand requests up"
REF="$SRC/plugins/leo-shared/skills/leo-shared-routing/references/outside-requests.md"
CTPO="$SRC/plugins/leo-ctpo/agents/leo-ctpo.md"
for s in 'Outside data' 'Outside requests' 'Outside writes' 'delete' 'more than 5' 'the brief did not name' 'none'; do
  check "the outside-requests rule says: $s" "$(grep -qF -- "$s" "$REF" 2>/dev/null && echo yes)" "yes"
done
check "the orchestrator points at the outside-requests rule" "$(grep -c 'outside-requests' "$CTPO")" "1"
check "the orchestrator agent stays under 10 KB" "$([[ $(wc -c < "$CTPO") -gt 10240 ]] && echo big)" ""
ok
