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
printf '#!/bin/bash\nif [ "$2" = list ]; then echo "[{\\"id\\":\\"leo-guardians@leo-local\\",\\"enabled\\":true}]"; fi\n' > "$FAKE"
check "hooks are wired when leo-guardians is enabled and no entry is duplicated" "$(LEO_CLAUDE_BIN="$FAKE" python3 "$SETUP" scan --root "$R" | jq -r '.hooks.wired')" "true"
mkdir -p "$R/.claude"; echo '{"hooks":{"PreToolUse":[{"hooks":[{"command":"bash x/leo-guard-git-footguns.sh"}]}]}}' > "$R/.claude/settings.local.json"
check "a duplicate hook entry in settings.local.json is reported" "$(LEO_CLAUDE_BIN="$FAKE" python3 "$SETUP" scan --root "$R" | jq -r '.hooks.duplicateHookEntries[0]')" ".claude/settings.local.json"
rm "$R/.claude/settings.local.json"
printf '#!/bin/bash\necho "[]"\n' > "$FAKE"
check "a missing leo-guardians is reported" "$(LEO_CLAUDE_BIN="$FAKE" python3 "$SETUP" scan --root "$R" | jq -r '.hooks.leoGuardians')" "missing"
printf '#!/bin/bash\nif [ "$2" = list ]; then echo "[]"; fi\n' > "$FAKE"
echo '{"theme":"x","enabledPlugins":{"other@x":true}}' > "$R/.claude/settings.local.json"
check "scan lists plugins not enabled in settings.local.json" "$(LEO_CLAUDE_BIN="$FAKE" python3 "$SETUP" scan --root "$R" | jq -r '.pluginsNotEnabledLocally | length > 5')" "true"
LEO_CLAUDE_BIN="$FAKE" python3 "$SETUP" apply --root "$R" --dry-run --install-plugin all >/dev/null
check "a dry run enables nothing locally" "$(jq -r '.enabledPlugins | length' "$R/.claude/settings.local.json")" "1"
LEO_CLAUDE_BIN="$FAKE" python3 "$SETUP" apply --root "$R" --install-plugin all >/dev/null
check "apply enables every leo-local plugin in settings.local.json" "$(jq -r '.enabledPlugins["leo-guardians@leo-local"]' "$R/.claude/settings.local.json")" "true"
check "apply keeps other settings.local.json content" "$(jq -r '.theme + (.enabledPlugins["other@x"]|tostring)' "$R/.claude/settings.local.json")" "xtrue"
GH="$WORK/global-home"; mkdir -p "$GH/.claude"; UB="$(python3 -m site --user-base)"; echo '{"model":"opus","keep":1}' > "$GH/.claude/settings.json"
HOME="$GH" PYTHONUSERBASE="$UB" python3 "$SETUP" apply --root "$R" --dry-run --global-settings | jq -e '.globalSettingsLog | map(test("CHANGE")) | any' >/dev/null
check "a dry run leaves the global settings alone" "$(jq -r '.model' "$GH/.claude/settings.json")" "opus"
HOME="$GH" PYTHONUSERBASE="$UB" python3 "$SETUP" apply --root "$R" --global-settings >/dev/null
check "--global-settings sets leo-ctpo as the default agent" "$(jq -r '.agent' "$GH/.claude/settings.json")" "leo-ctpo"
check "--global-settings keeps unrelated global keys" "$(jq -r '.keep' "$GH/.claude/settings.json")" "1"
HOME="$GH" PYTHONUSERBASE="$UB" python3 "$SETUP" apply --root "$R" >/dev/null; rm -f "$GH/.claude/settings.json"
HOME="$GH" PYTHONUSERBASE="$UB" python3 "$SETUP" apply --root "$R" >/dev/null
check "apply without the flag never creates global settings" "$(test -f "$GH/.claude/settings.json" && echo yes || echo no)" "no"
check "a rescan has nothing left to enable" "$(LEO_CLAUDE_BIN="$FAKE" python3 "$SETUP" scan --root "$R" | jq -r '.pluginsNotEnabledLocally | length')" "0"
check "a feature map marked n/a is not reported missing" "$(python3 "$SETUP" scan --root "$R" | jq -r '.featureMap.state')" "n/a"
python3 "$SETUP" apply --root "$R" --set "Feature map=.docs/agents/feature-map.md" >/dev/null
check "scan reports a missing feature map" "$(python3 "$SETUP" scan --root "$R" | jq -r '.featureMap.state')" "missing"
mkdir -p "$R/.docs/agents"; printf '# Feature map\n\n## Billing\n\n## Settings\n' > "$R/.docs/agents/feature-map.md"
check "scan counts the feature map entries" "$(python3 "$SETUP" scan --root "$R" | jq -r '.featureMap.entries')" "2"
python3 "$SETUP" apply --root "$R" --set "Feature map=\`.docs/agents/feature-map.md\`, built with the feature-map skill." >/dev/null
check "a feature map value with prose resolves to its backticked path" "$(python3 "$SETUP" scan --root "$R" | jq -r '.featureMap.path')" ".docs/agents/feature-map.md"
