# Shared setup and helpers for tests/run.sh (sourced, not executed).
set -u
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# Infrastructure plugin (hooks, rules, agents, bin, settings, plugin.json)
ROOT="$SRC/plugins/leo-shared-core"
# All plugins that carry skills/commands (no duplication, no symlinks — each skill lives in exactly one)
SKILL_PLUGINS=(
  "$SRC/plugins/leo-shared-core"
  "$SRC/plugins/leo-orchestrator-plan"
  "$SRC/plugins/leo-designer"
  "$SRC/plugins/leo-reviewer-code"
  "$SRC/plugins/leo-reviewer-codebase"
  "$SRC/plugins/leo-maintainer-operate"
  "$SRC/plugins/leo-shared-commands"
  "$SRC/plugins/leo-product-ideate"
  "$SRC/plugins/leo-product-build"
  "$SRC/plugins/leo-product-operate"
  "$SRC/plugins/leo-shared-verify"
  "$SRC/plugins/leo-factory-infra"
  "$SRC/plugins/leo-factory-improve"
  "$SRC/plugins/leo-factory-watch"
  "$SRC/plugins/leo-factory-self"
  "$SRC/plugins/leo-product-design-ui"
  "$SRC/plugins/leo-product-design-review"
)
PASS=0; FAIL=0
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
sk() {
  local name="$1"
  for p in "${SKILL_PLUGINS[@]}"; do
    local r
    r="$(find "$p/skills" -mindepth 1 -maxdepth 1 -type d -name "$name" 2>/dev/null | head -1)"
    if [[ -z "$r" ]]; then
      r="$(find "$p/commands" -mindepth 1 -maxdepth 1 -type d -name "$name" 2>/dev/null | head -1)"
    fi
    if [[ -n "$r" ]]; then echo "$r"; return; fi
  done
}
LEO_SKILL_FILES=()
for p in "${SKILL_PLUGINS[@]}"; do
  while IFS= read -r f; do LEO_SKILL_FILES+=("$f"); done < <(find "$p/skills" -name SKILL.md 2>/dev/null | sort)
  while IFS= read -r f; do LEO_SKILL_FILES+=("$f"); done < <(find "$p/commands" -name SKILL.md 2>/dev/null | sort)
done
LEO_SKILL_DIRS=(); for f in "${LEO_SKILL_FILES[@]}"; do LEO_SKILL_DIRS+=("$(dirname "$f")/"); done
hp() { find "$ROOT/hooks" -name "$1" -type f | head -1; }
ok()   { PASS=$((PASS+1)); }
bad()  { FAIL=$((FAIL+1)); echo "FAIL: $1"; }
check() { if [[ "$2" == "$3" ]]; then ok; else bad "$1 (expected '$3', got '$2')"; fi; }
