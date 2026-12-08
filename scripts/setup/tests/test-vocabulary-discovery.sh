# sourced by tests/run.sh; uses its helpers and variables.
# Run directly: bash scripts/setup/tests/test-vocabulary-discovery.sh
[[ -n "${SRC:-}" ]] || source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/tests/lib.sh"
echo "== setup vocabulary discovery"
out="$(python3 - "$SRC/scripts/setup/leo-setup.py" <<'PY'
import importlib.util, sys
spec = importlib.util.spec_from_file_location("leo_setup", sys.argv[1])
mod = importlib.util.module_from_spec(spec); sys.modules["leo_setup"] = mod; spec.loader.exec_module(mod)
table = {k.name for k in mod.parse_concept_table(mod.find_concepts_file().read_text())}
print("table-has-base-branch", "Base branch" in table)
print("table-wider-than-fallback", len(table) > len(mod.FALLBACK_KEYS))
vocab = [k.name for k in mod.discover_vocabulary({"Feature map": "x.md"})]
print("repo-extra-kept", "Feature map" in vocab)
print("ids-valid", all(__import__("re").fullmatch(r"[A-Za-z_][A-Za-z0-9_-]*", mod._input_id(n)) for n in vocab))
text = "# R\n\n## Orchestrator\n\n- **Base branch:** `staging`. (note)\n- **Custom:** keep me\n\n## Other\n"
orig = mod.parse_orchestrator_keys(text)
print("parses-colon-inside", orig.get("Base branch") == "`staging`.")
print("unchanged-is-identical", mod.upsert_orchestrator(text, dict(orig), orig) == text)
out = mod.upsert_orchestrator(text, {**orig, "Tracker": "Linear"}, orig)
print("adds-new-keeps-rest", "- **Tracker:** Linear" in out and "- **Custom:** keep me" in out and "(note)" in out and out.index("Tracker") < out.index("## Other"))
PY
)"
for name in table-has-base-branch table-wider-than-fallback repo-extra-kept ids-valid parses-colon-inside unchanged-is-identical adds-new-keeps-rest; do
  check "$name" "$(grep "^$name " <<<"$out" | awk '{print $2}')" "True"
done
