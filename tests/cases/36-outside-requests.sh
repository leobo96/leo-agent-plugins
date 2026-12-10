# sourced by tests/run.sh; uses its helpers and variables
echo "== outside requests: only the orchestrator calls adapters; roles hand requests up"
REF="$SRC/plugins/leo-shared/skills/leo-shared-routing/references/outside-requests.md"
CTPO="$SRC/plugins/leo-ctpo/agents/leo-ctpo.md"
for s in 'Outside data' 'Outside requests' 'Outside writes' 'delete' 'more than 5' 'the brief did not name' 'none' 'hub passes'; do
  check "the outside-requests rule says: $s" "$(grep -qF -- "$s" "$REF" 2>/dev/null && echo yes)" "yes"
done
check "the orchestrator points at the outside-requests rule" "$(grep -c 'outside-requests' "$CTPO")" "1"
check "the orchestrator agent stays under 10 KB" "$([[ $(wc -c < "$CTPO") -gt 10240 ]] && echo big)" ""
for pair in "leo-product/skills/leo-product-pm-create-tracker-issue:tracker" "leo-product/skills/leo-product-pm-prd-to-tracker-work:tracker" "leo-prod-ops/skills/leo-prod-ops-write-support-articles:support-inbox"; do
  d="$SRC/plugins/${pair%%:*}/SKILL.md"; al="${pair##*:}"
  for needle in 'Outside requests' 'main session' "\`$al\` dependency"; do
    check "${pair%%:*} says: $needle" "$(grep -qF -- "$needle" "$d" && echo yes)" "yes"
  done
done
check "no agent but the orchestrator has an outside tool in its tools line" "$(grep -lE '^tools:.*mcp__' "$SRC"/plugins/*/agents/*.md | grep -v leo-ctpo.md | tr '\n' ' ')" ""
check "every agent but the orchestrator denies outside tools (disallowedTools: mcp__*)" "$(grep -L '^disallowedTools:.*mcp__\*' "$SRC"/plugins/*/agents/*.md | grep -v leo-ctpo.md | tr '\n' ' ')" ""
for f in "$SRC"/plugins/leo-adapters/skills/*/SKILL.md; do
  srv=$(grep -m1 '^allowed-tools:' "$f" | grep -oE 'mcp__[A-Za-z0-9_-]+__' | head -1)
  [[ -n "$srv" ]] || continue
  check "the orchestrator tools line allows the $srv server of $(basename "$(dirname "$f")")" "$(grep -m1 '^tools:' "$CTPO" | grep -qF -- "$srv*" && echo yes)" "yes"
done
check "no skill outside leo-adapters allowlists an outside tool" "$(grep -lE '^allowed-tools:.*mcp__' "$SRC"/plugins/*/skills/*/SKILL.md | grep -v '/leo-adapters/' | tr '\n' ' ')" ""
for a in leo-product/agents/leo-pm.md leo-prod-ops/agents/leo-product-maintain.md; do
  check "$a asks for outside changes in its report (Outside requests)" "$(grep -qF 'Outside requests' "$SRC/plugins/$a" && echo yes)" "yes"
done
ok
