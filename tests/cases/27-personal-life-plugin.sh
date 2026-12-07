# sourced by tests/run.sh; uses its helpers and variables
echo "== personal-life plugin and marketplace entries"
PL="$SRC/plugins/leo-personal-life-plugin"
MKT="$SRC/.claude-plugin/marketplace.json"
CL="$SRC/plugins/leo-core-plugin"

check "leo-personal-life-plugin manifest name" "$(jq -r '.name' "$PL/.claude-plugin/plugin.json")" "leo-personal-life-plugin"
check "marketplace lists leo-personal-life-plugin" "$(jq -r '.plugins[] | select(.name=="leo-personal-life-plugin") | .name' "$MKT")" "leo-personal-life-plugin"
check "marketplace version matches plugin.json" "$(jq -r '.plugins[] | select(.name=="leo-personal-life-plugin") | .version' "$MKT")" "$(jq -r '.version' "$PL/.claude-plugin/plugin.json")"
check "marketplace source resolves to the plugin" "$(cd "$SRC/$(jq -r '.plugins[] | select(.name=="leo-personal-life-plugin") | .source' "$MKT")" && pwd)" "$PL"

check "personal-life skills are named for their folders" "$(for f in "$PL"/skills/*/SKILL.md; do d="$(basename "$(dirname "$f")")"; sed -n 2p "$f" | grep -qx "name: $d" || echo "$d"; done | tr '\n' ' ')" ""
check "personal-life commands are named for their folders" "$(for f in "$PL"/commands/*/SKILL.md; do d="$(basename "$(dirname "$f")")"; sed -n 2p "$f" | grep -qx "name: $d" || echo "$d"; done | tr '\n' ' ')" ""
check "vendored resume skills keep a LICENSE" "$(for d in leo-tech-resume-writer leo-resume-ats-optimizer leo-cover-letter-writer; do [[ -f "$PL/commands/$d/LICENSE" ]] || echo "$d"; done | tr '\n' ' ')" ""
check "leo-skill-discovery-installer is vendored with its LICENSE" "$([[ -f "$CL/skills/leo-skill-discovery-installer/SKILL.md" && -f "$CL/skills/leo-skill-discovery-installer/LICENSE" ]] && echo ok || echo missing)" "ok"

check "every marketplace entry matches its plugin.json" "$(jq -r '.plugins[] | .name + " " + .source' "$MKT" | while read -r name source; do [[ "$(jq -r '.name' "$SRC/$source/.claude-plugin/plugin.json" 2>/dev/null)" == "$name" ]] || echo "$name"; done | tr '\n' ' ')" ""
