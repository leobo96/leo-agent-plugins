# sourced by tests/run.sh; uses its helpers and variables.
# Run directly: bash scripts/setup/tests/test-agents-md.sh
[[ -n "${SRC:-}" ]] || source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/tests/lib.sh"
echo "== setup reads AGENTS.md"
SETUP="$SRC/scripts/setup/leo-setup.py"
R="$WORK/agents-md-repo"; rm -rf "$R"; mkdir -p "$R"; git -C "$R" init -q -b main
printf '# Repo\n\n## Orchestrator\n\n- **Package manager:** pnpm\n' > "$R/AGENTS.md"
scan="$(python3 "$SETUP" scan --root "$R")"
check "scan names AGENTS.md as the instructions file" "$(jq -r '.instructionsFile | endswith("AGENTS.md")' <<<"$scan")" "true"
check "scan keeps the claudeMd field for older callers" "$(jq -r '.claudeMd | endswith("AGENTS.md")' <<<"$scan")" "true"
check "a key defined in AGENTS.md has AGENTS.md as home" "$(jq -r '.keys[] | select(.name=="Package manager") | .home' <<<"$scan")" "AGENTS.md"
fill=(); while IFS= read -r name; do fill+=(--set "$name=n/a - test"); done < <(jq -r '.undefinedKeys[]' <<<"$scan")
python3 "$SETUP" apply --root "$R" "${fill[@]}" --set "Package manager=npm" >/dev/null
check "apply updates the key inside AGENTS.md" "$(grep -c '^- \*\*Package manager:\*\* npm' "$R/AGENTS.md")" "1"
check "apply does not create CLAUDE.md beside AGENTS.md" "$(test -e "$R/CLAUDE.md" && echo yes || echo no)" "no"
E="$WORK/agents-md-empty"; rm -rf "$E"; mkdir -p "$E"; git -C "$E" init -q -b main
check "a repo with neither file reports no instructions file" "$(python3 "$SETUP" scan --root "$E" | jq -r '.instructionsFile')" "null"
