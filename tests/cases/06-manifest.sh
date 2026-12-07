# sourced by tests/run.sh; uses its helpers and variables
echo "== manifest"
jq -e . "$ROOT/hooks/hooks.json" >/dev/null || bad "hooks.json invalid"
