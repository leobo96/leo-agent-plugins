# sourced by tests/run.sh; uses its helpers and variables.
# Run directly: bash scripts/setup/tests/test-prereq-vocabulary-detection.sh
[[ -n "${SRC:-}" ]] || source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/tests/lib.sh"
echo "== setup prerequisite detection (globs and vocabulary)"
missing() { # repo -> comma list of missing prerequisite ids
  python3 - "$SRC/scripts/setup/leo-setup.py" "$1" <<'PY'
import importlib.util, sys
from pathlib import Path
spec = importlib.util.spec_from_file_location("leo_setup", sys.argv[1])
mod = importlib.util.module_from_spec(spec); sys.modules["leo_setup"] = mod; spec.loader.exec_module(mod)
print(",".join(e["id"] for e in mod.missing_prereqs(Path(sys.argv[1]).parent, Path(sys.argv[2]))))
PY
}
mk() { rm -rf "$1"; mkdir -p "$1"; git -C "$1" init -q -b main; echo '{"dependencies":{"hono":"4"}}' > "$1/package.json"; }
has() { grep -q "$2" <<<"$1" && echo yes || echo no; }

A="$WORK/vocab-a"; mk "$A"
check "hono repo with no API client is asked for api-client-request" "$(has "$(missing "$A")" api-client-request)" "yes"
mkdir -p "$A/bruno/main-api"; echo 'meta {}' > "$A/bruno/main-api/x.bru"; git -C "$A" add bruno/main-api/x.bru
check "a nested Bruno request satisfies api-client-request" "$(has "$(missing "$A")" api-client-request)" "no"

B="$WORK/vocab-b"; mk "$B"; printf '# R\n\n## Orchestrator\n\n- **API client:** Bruno\n' > "$B/CLAUDE.md"
check "the API client key satisfies api-client-request" "$(has "$(missing "$B")" api-client-request)" "no"

C="$WORK/vocab-c"; mk "$C"; mkdir -p "$C/apps/web"
echo 'export const x = 1' > "$C/apps/web/a.ct.test.tsx"; echo '{"include":["**/*.ct.test.tsx"]}' > "$C/apps/web/vitest.unit.config.ts"
git -C "$C" add apps/web/a.ct.test.tsx apps/web/vitest.unit.config.ts
check "a nested vitest config that mentions ct.test satisfies the split" "$(has "$(missing "$C")" vitest-node-browser-split)" "no"
