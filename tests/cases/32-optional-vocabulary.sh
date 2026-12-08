# sourced by tests/run.sh; uses its helpers and variables
echo "== optional vocabulary keys (harness names)"
CONCEPTS="$(sk leo-constitution-repo-concepts)/references/concepts.md"
OPTIONAL_KEYS=("Ask-user tool" "Cheap model" "Standard model" "Strong model")
optional_section="$(awk '/^## Optional keys/{found=1} found' "$CONCEPTS")"
for key in "${OPTIONAL_KEYS[@]}"; do
  check "concept table lists optional key '$key'" "$(grep -c "\`$key\`" <<<"$optional_section" | awk '{print ($1>0) ? "yes" : "no"}')" "yes"
done

SETUP="$SRC/scripts/setup/leo-setup.py"
R="$WORK/optional-vocab"; rm -rf "$R"; mkdir -p "$R"; git init -q -b main "$R"
scan="$(python3 "$SETUP" scan --root "$R")"
for key in "${OPTIONAL_KEYS[@]}"; do
  check "setup does not require optional key '$key'" "$(jq -r --arg k "$key" '[.undefinedKeys[]] | index($k) == null' <<<"$scan")" "true"
done

hook_keys="$(CLAUDE_PROJECT_DIR="$R" CLAUDE_PLUGIN_ROOT="$ROOT" python3 -c "
import importlib.util
spec = importlib.util.spec_from_file_location('leo_prereqs', '$ROOT/hooks/leo-prereqs.py')
module = importlib.util.module_from_spec(spec); spec.loader.exec_module(module)
print('|'.join(module.vocabulary_keys()))")"
for key in "${OPTIONAL_KEYS[@]}"; do
  check "session warning does not count optional key '$key'" "$(grep -c "$key" <<<"$hook_keys" | awk '{print ($1>0) ? "listed" : "absent"}')" "absent"
done

core_in() { (cd "$1" && bash "$ROOT/hooks/guards/leo-load-core.sh" </dev/null | jq -r '.hookSpecificOutput.additionalContext'); }
printf '# Repo\n\n## Orchestrator\n' > "$R/AGENTS.md"
default_core="$(core_in "$R")"
check "unset keys keep the Claude names in the injected mapping" "$(grep -c 'ask-user. is the AskUserQuestion tool' <<<"$default_core")" "1"
printf '# Repo\n\n## Orchestrator\n- **Ask-user tool:** AskMe\n- **Cheap model:** tiny\n- **Standard model:** mid\n- **Strong model:** big\n' > "$R/AGENTS.md"
custom_core="$(core_in "$R")"
check "a repo's ask-user key replaces the tool name in the mapping" "$(grep -c 'ask-user. is the AskMe tool' <<<"$custom_core")" "1"
check "model keys replace the tier names in the mapping" "$(grep -c 'cheap. is tiny, .standard. is mid, .strong. is big' <<<"$custom_core")" "1"

printf '# Repo\n\n## Orchestrator\n- **Ask-user tool:** `opus_ask`\n- **Strong model:** `big`\n' > "$R/AGENTS.md"
clash_core="$(core_in "$R")"
check "a tool name containing another default is not rewritten by a later key" "$(grep -c 'ask-user. is the opus_ask tool' <<<"$clash_core")" "1"
check "the strong key still applies beside it" "$(grep -c 'strong. is big' <<<"$clash_core")" "1"
printf '# Repo\n\n## Orchestrator\n- **Cheap model:** `sonnet-mini`\n- **Standard model:** `gpt-std`\n' > "$R/AGENTS.md"
clash_models="$(core_in "$R")"
check "a model value containing another default is not rewritten by a later key" "$(grep -c 'cheap. is sonnet-mini, .standard. is gpt-std' <<<"$clash_models")" "1"
printf '# Repo\n\n## Orchestrator\n- **Cheap model:** `a&b`\n' > "$R/AGENTS.md"
check "an ampersand in a value is kept literally" "$(grep -c 'cheap. is a&b,' <<<"$(core_in "$R")")" "1"
