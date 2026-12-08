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

B="$WORK/agents-md-both"; rm -rf "$B"; mkdir -p "$B"; git init -q -b main "$B"
printf '# Agents\n\nShared notes for other tools.\n' > "$B/AGENTS.md"
printf '# Repo\n\n## Orchestrator\n\n- **Package manager:** pnpm\n' > "$B/CLAUDE.md"
both="$(python3 "$SETUP" scan --root "$B")"
check "with a stub AGENTS.md, scan picks the file that holds the Orchestrator keys" "$(jq -r '.instructionsFile | endswith("CLAUDE.md")' <<<"$both")" "true"
check "a key in CLAUDE.md keeps CLAUDE.md as home when AGENTS.md is only a stub" "$(jq -r '.keys[] | select(.name=="Package manager") | .home' <<<"$both")" "CLAUDE.md"
fillb=(); while IFS= read -r name; do fillb+=(--set "$name=n/a - test"); done < <(jq -r '.undefinedKeys[]' <<<"$both")
python3 "$SETUP" apply --root "$B" "${fillb[@]}" --set "Package manager=npm" >/dev/null
check "apply updates the key in the file the hooks read" "$(grep -c '^- \*\*Package manager:\*\* npm' "$B/CLAUDE.md")" "1"
check "that key is not duplicated into repo-values.json" "$(jq -r 'has("Package manager")' "$B/.claude/repo-values.json" 2>/dev/null || echo false)" "false"

session_text() { CLAUDE_PROJECT_DIR="$1" CLAUDE_PLUGIN_ROOT="$ROOT" python3 "$SRC/scripts/setup/leo-prereqs.py" session | jq -r '.hookSpecificOutput.additionalContext'; }
P="$WORK/agents-md-session"; rm -rf "$P"; mkdir -p "$P"; git init -q -b main "$P"
printf '# Repo\n\n## Orchestrator\n\n- **Base branch:** main\n' > "$P/AGENTS.md"
check "the session warning does not list a key defined in AGENTS.md" "$(session_text "$P" | grep -c 'Base branch')" "0"
Q="$WORK/agents-md-session-both"; rm -rf "$Q"; mkdir -p "$Q"; git init -q -b main "$Q"
printf '# Agents\n\nNotes.\n' > "$Q/AGENTS.md"; printf '# Repo\n\n## Orchestrator\n\n- **Base branch:** main\n' > "$Q/CLAUDE.md"
check "the session warning still reads CLAUDE.md when AGENTS.md is a stub" "$(session_text "$Q" | grep -c 'Base branch')" "0"
