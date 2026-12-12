# sourced by tests/run.sh; uses its helpers and variables
echo "== every agent file carries the interface contract (Scope/Lanes/Never/Report/Handoff, in order)"
missing=""
for f in "$SRC"/plugins/*/agents/*.md; do
  sections="$(grep -E '^## (Scope|Lanes|Never|Report|Handoff)$' "$f" | tr '\n' ' ')"
  [[ "$sections" == "## Scope ## Lanes ## Never ## Report ## Handoff " ]] || missing+="${f#"$SRC"/}:sections "
  grep -qE '^\*\*Reports to:\*\* .*Mandatory, always' "$f" || missing+="${f#"$SRC"/}:reports-to "
  grep -q '^Lane-load:' "$f" || missing+="${f#"$SRC"/}:lane-load "
done
check "every agent file has the mandatory interface sections in order" "$missing" ""
ok
