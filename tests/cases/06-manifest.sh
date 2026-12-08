# sourced by tests/run.sh; uses its helpers and variables
echo "== manifest"
jq -e . "$HOOKS/hooks.settings.json" >/dev/null || bad "hooks.settings.json invalid"
