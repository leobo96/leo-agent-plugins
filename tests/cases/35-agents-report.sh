# sourced by tests/run.sh; uses its helpers and variables
echo "== every agent reports, always (a mandatory Reports to line in each agent file)"
missing=""
for f in "$SRC"/plugins/*/agents/*.md; do
  grep -qE '^\*\*Reports to:\*\* .*Mandatory, always' "$f" || missing+="${f#"$SRC"/} "
done
check "every agent file has a mandatory Reports to line" "$missing" ""
ok
