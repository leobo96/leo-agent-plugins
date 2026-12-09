# Shared setup and helpers for tests/run.sh (sourced, not executed).
set -u
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# Guard plugin (hooks, biome-plugins); no skills/commands of its own
ROOT="$SRC/plugins/leo-guardians"
# Constitution plugin carries the four core soft skills
# All plugins that carry skills/commands (no duplication, no symlinks — each skill lives in exactly one)
SKILL_PLUGINS=(
  "$SRC/plugins/leo-constitution"
  "$SRC/plugins/leo-librarian"
  "$SRC/plugins/leo-soft-skills"
  "$SRC/plugins/leo-admin-commands"
  "$SRC/plugins/leo-product"
  "$SRC/plugins/leo-prod-ops"
  "$SRC/plugins/leo-qa"
  "$SRC/plugins/leo-security"
  "$SRC/plugins/leo-dev-ex"
  "$SRC/plugins/leo-platform"
  "$SRC/plugins/leo-ctpo"
  "$SRC/plugins/leo-guardians"
  "$SRC/plugins/leo-composition-root"
  "$SRC/plugins/leo-personal"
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
HOOKS="$SRC/plugins/leo-guardians/hooks"
hp() { find "$HOOKS" -name "$1" -type f | head -1; }
ok()   { PASS=$((PASS+1)); }
bad()  { FAIL=$((FAIL+1)); echo "FAIL: $1"; }
check() { if [[ "$2" == "$3" ]]; then ok; else bad "$1 (expected '$3', got '$2')"; fi; }
