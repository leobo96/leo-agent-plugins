# sourced by tests/run.sh; uses its helpers and variables
echo "== skill folders"
# Every plugin that ships a skills/ folder lists ./skills/ in plugin.json .skills
for pj in "$SRC"/plugins/*/.claude-plugin/plugin.json; do
  plugin_dir="$(cd "$(dirname "$pj")/.." && pwd)"
  if [[ -d "$plugin_dir/skills" && -n "$(ls -A "$plugin_dir/skills" 2>/dev/null)" ]]; then
    want="./skills/"; [[ -d "$plugin_dir/commands" ]] && want="./commands/,./skills/"
    [[ "$(jq -r '.skills | join(",")' "$pj")" == "$want" ]] || bad "$(basename "$plugin_dir"): plugin.json .skills must list $want when it ships a skills/ folder"
  fi
done
# Each skill lives directly under its own plugin's skills/ or commands/
for file in "${LEO_SKILL_FILES[@]}"; do
  skill_dir="$(dirname "$file")"
  skill="$(basename "$skill_dir")"
  plugin_dir="$(cd "$skill_dir/../.." && pwd)"
  [[ -f "$plugin_dir/.claude-plugin/plugin.json" ]] || bad "$skill: no plugin manifest in $plugin_dir"
  parent="$(basename "$(dirname "$skill_dir")")"
  [[ "$parent" == "skills" || "$parent" == "commands" ]] || bad "$skill: not a direct child of skills/ or commands/ in its plugin"
done
check "no skill is nested inside another skill" "$(find "$SRC/plugins" -path '*/skills/*/*/SKILL.md' -o -path '*/commands/*/*/SKILL.md' | wc -l | tr -d ' ')" "0"
ok
