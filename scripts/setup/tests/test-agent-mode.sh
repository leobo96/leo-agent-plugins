# sourced by tests/run.sh; uses its helpers and variables.
# Run directly: bash scripts/setup/tests/test-agent-mode.sh
[[ -n "${SRC:-}" ]] || source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/tests/lib.sh"
echo "== setup agent mode"
SETUP="$SRC/scripts/setup/leo-setup.py"
R="$WORK/agent-repo"; rm -rf "$R"; mkdir -p "$R"; git -C "$R" init -q -b main
printf '# Repo\n\n## Orchestrator\n\n- **Base branch:** `staging`. (note)\n- **Custom thing:** keep\n\n<!-- marker -->\n\n## Next\n' > "$R/CLAUDE.md"
echo '{"dependencies":{"hono":"4"}}' > "$R/package.json"; echo '{}' > "$R/pnpm-lock.yaml"
scan="$(python3 "$SETUP" scan --root "$R")"
check "scan lists the vocabulary" "$(jq '.keys | length > 50' <<<"$scan")" "true"
check "scan marks a defined key" "$(jq -r '.keys[] | select(.name=="Base branch") | .defined' <<<"$scan")" "true"
check "scan keeps a repo-only key" "$(jq -r '[.keys[].name] | index("Custom thing") != null' <<<"$scan")" "true"
check "scan reports the missing prerequisite" "$(jq -r '[.missingPrereqs[].id] | index("api-client-request") != null' <<<"$scan")" "true"
before="$(cat "$R/CLAUDE.md")"
dry="$(python3 "$SETUP" apply --root "$R" --dry-run --set "Tracker=Linear" --set "API client=Bruno")"
check "dry run writes nothing" "$(cat "$R/CLAUDE.md")" "$before"
check "dry run reports where each key would go" "$(jq -r '.writtenTo.repoValues | index("Tracker") != null' <<<"$dry")" "true"
check "dry run leaves CLAUDE.md out of it for a new key" "$(jq -r '.claudeMdDiff' <<<"$dry")" ""
check "scan says the setup is incomplete" "$(jq -r '.complete' <<<"$scan")" "false"
partial="$(python3 "$SETUP" apply --root "$R" --set "Tracker=Linear" 2>/dev/null)"; code=$?
check "apply refuses while keys are empty" "$code" "1"
check "the refusal lists the missing keys" "$(jq -r '.missingKeys | length > 50' <<<"$partial")" "true"
check "a refused apply writes nothing" "$(cat "$R/CLAUDE.md")" "$before"
check "a dry run reports the missing keys without failing" "$(jq -r '.missingKeys | length > 50' <<<"$dry")" "true"
fill=(); while IFS= read -r name; do fill+=(--set "$name=n/a - test"); done < <(jq -r '.undefinedKeys[]' <<<"$scan")
python3 "$SETUP" apply --root "$R" "${fill[@]}" --set "Tracker=Linear" --set "API client=Bruno" --path "api-client-request=bruno" --install api-client-request > "$WORK/agent-apply.json"
check "apply succeeds once every key has a value" "$(jq -r '.complete' "$WORK/agent-apply.json")" "true"
check "a completed repo scans as complete" "$(python3 "$SETUP" scan --root "$R" | jq -r '.complete')" "true"
check "a new key goes to repo-values.json" "$(jq -r '.Tracker' "$R/.claude/repo-values.json")" "Linear"
check "CLAUDE.md does not grow with new keys" "$(grep -c 'Tracker' "$R/CLAUDE.md")" "0"
check "apply keeps existing lines as written" "$(grep -c 'staging`. (note)' "$R/CLAUDE.md")" "1"
python3 "$SETUP" apply --root "$R" --set "Base branch=main" >/dev/null
check "a key already in CLAUDE.md is updated there" "$(grep -c '^- \*\*Base branch:\*\* main' "$R/CLAUDE.md")" "1"
check "an updated CLAUDE.md key is not duplicated into the file" "$(jq -r 'has("Base branch")' "$R/.claude/repo-values.json")" "false"
check "scan reports each key's home" "$(python3 "$SETUP" scan --root "$R" | jq -r '[.keys[] | select(.name=="Tracker") | .home][0]')" "repo-values.json"
check "the hook reader finds a cold key" "$(bash -c 'source "$1/plugins/leo-guardians/hooks/leo-lib.sh"; leo_repo_value "tracker" "$2"' _ "$SRC" "$R")" "Linear"
check "apply records the path override" "$(jq -r '."api-client-request".path' "$R/.claude/prereqs.json")" "bruno"
check "apply installs the prerequisite template" "$(test -f "$R/bruno/example-endpoint.http" && echo yes)" "yes"
python3 "$SETUP" apply --root "$R" --ignore api-client-request > /dev/null
check "apply can ignore a prerequisite" "$(jq -r '."api-client-request".ignore' "$R/.claude/prereqs.json")" "true"
session_text() { CLAUDE_PROJECT_DIR="$1" CLAUDE_PLUGIN_ROOT="$ROOT" python3 "$SRC/plugins/leo-guardians/hooks/leo-prereqs.py" session | jq -r '.hookSpecificOutput.additionalContext // ""'; }
check "session start is quiet once every key has a value" "$(session_text "$R" | grep -c 'vocabulary key')" "0"
P="$WORK/partial-repo"; rm -rf "$P"; mkdir -p "$P"; git -C "$P" init -q -b main
printf '# Repo\n\n## Orchestrator\n\n- **Base branch:** staging\n' > "$P/CLAUDE.md"
check "session start warns about undefined keys" "$(session_text "$P" | grep -c 'vocabulary key(s) have no value')" "1"
check "the warning names a missing key" "$(session_text "$P" | grep -c 'Integration branch')" "1"
FAKE="$WORK/fake-claude"; printf '#!/bin/bash\nif [ "$2" = list ]; then echo "[{\\"id\\":\\"leo-guardians@leo-local\\"}]"; else echo "$@" >> "%s/claude-calls"; fi\n' "$WORK" > "$FAKE"; chmod +x "$FAKE"
pscan="$(LEO_CLAUDE_BIN="$FAKE" python3 "$SETUP" scan --root "$R")"
check "scan lists the marketplace plugins not yet installed" "$(jq -r '.missingPlugins | index("leo-constitution") != null and index("leo-guardians") == null' <<<"$pscan")" "true"
LEO_CLAUDE_BIN="$FAKE" python3 "$SETUP" apply --root "$R" --dry-run --install-plugin all | jq -e '.pluginLog | length > 5' >/dev/null
check "a dry run installs no plugin" "$(test -f "$WORK/claude-calls" && echo yes || echo no)" "no"
LEO_CLAUDE_BIN="$FAKE" python3 "$SETUP" apply --root "$R" --install-plugin all >/dev/null
check "apply installs each missing plugin and skips installed ones" "$(grep -c 'plugin install' "$WORK/claude-calls")" "$(jq '.missingPlugins | length' <<<"$pscan")"
check "an installed plugin is not reinstalled" "$(grep -c 'leo-guardians@leo-local' "$WORK/claude-calls")" "0"
