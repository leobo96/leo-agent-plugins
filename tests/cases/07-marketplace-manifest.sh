# sourced by tests/run.sh; uses its helpers and variables
echo "== marketplace manifest"
MKT="$SRC/.claude-plugin/marketplace.json"; PJ="$ROOT/.claude-plugin/plugin.json"
ROOT_NAME="$(jq -r '.name' "$PJ")"
ROOT_VERSION="$(jq -r '.version' "$PJ")"
ROOT_SOURCE="./plugins/$(basename "$ROOT")"
jq -e . "$MKT" >/dev/null && ok || bad "marketplace.json invalid"
check "marketplace has entry for ROOT plugin" "$(jq -r --arg n "$ROOT_NAME" '.plugins[] | select(.name==$n) | .name' "$MKT")" "$ROOT_NAME"
check "marketplace version matches plugin.json" "$(jq -r --arg n "$ROOT_NAME" '.plugins[] | select(.name==$n) | .version' "$MKT")" "$ROOT_VERSION"
check "marketplace source resolves to the ROOT plugin" "$(cd "$SRC/$(jq -r --arg n "$ROOT_NAME" '.plugins[] | select(.name==$n) | .source' "$MKT")" && pwd)" "$ROOT"
for plugin_dir in "$SRC"/plugins/*/; do
  plugin="$(basename "$plugin_dir")"; claude_pj="$plugin_dir.claude-plugin/plugin.json"; hermes_pj="${plugin_dir}plugin.json"
  [[ -f "$hermes_pj" ]] || { bad "$plugin has no Hermes plugin.json at the plugin root"; continue; }
  check "$plugin Hermes manifest name matches .claude-plugin" "$(jq -r '.name' "$hermes_pj")" "$(jq -r '.name' "$claude_pj")"
  check "$plugin Hermes manifest version matches .claude-plugin" "$(jq -r '.version' "$hermes_pj")" "$(jq -r '.version' "$claude_pj")"
  check "$plugin marketplace version matches .claude-plugin" "$(jq -r --arg n "$plugin" '.plugins[] | select(.name==$n) | .version' "$MKT")" "$(jq -r '.version' "$claude_pj")"
done
