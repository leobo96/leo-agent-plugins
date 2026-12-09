# sourced by tests/run.sh; uses its helpers and variables
echo "== optional vocabulary keys (harness names)"
CONCEPTS="$(sk leo-composition-root-repo-concepts)/references/concepts.md"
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
spec = importlib.util.spec_from_file_location('leo_prereqs', '$SRC/scripts/setup/leo-prereqs.py')
module = importlib.util.module_from_spec(spec); spec.loader.exec_module(module)
print('|'.join(module.vocabulary_keys()))")"
for key in "${OPTIONAL_KEYS[@]}"; do
  check "session warning does not count optional key '$key'" "$(grep -c "$key" <<<"$hook_keys" | awk '{print ($1>0) ? "listed" : "absent"}')" "absent"
done
