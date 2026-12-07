# sourced by tests/run.sh; uses its helpers and variables
echo "== rule to enforcer map"
python3 "$SRC/scripts/leo-enforcement-map.py" --check >"$WORK/map.out" 2>&1 || bad "docs/raw_sources/enforcement.md is stale or a rule has no entry: $(head -3 "$WORK/map.out" | tr '\n' ' ')"
ok
