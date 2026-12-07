#!/usr/bin/env bash
# Eval for leo-librarian-docs-governance — SKILL.md frontmatter, references resolution, docs governance rules.
# Run standalone: bash this file from any cwd.
set -u

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$HERE/.." && pwd)"
SKILL="leo-librarian-docs-governance"
SKILL_MD="$SKILL_DIR/SKILL.md"

PASS=0
FAIL=0
ok()  { printf 'ok   %s: %s\n' "$SKILL" "$1"; PASS=$((PASS+1)); }
bad() { printf 'BAD  %s: %s\n' "$SKILL" "$1"; FAIL=$((FAIL+1)); }

echo "== eval $SKILL"

# --- structural: SKILL.md frontmatter ---
[[ -f "$SKILL_MD" ]] && ok "SKILL.md present" || bad "SKILL.md missing"
[[ "$(sed -n 1p "$SKILL_MD" 2>/dev/null)" == "---" ]] && ok "frontmatter opens on line 1" || bad "frontmatter missing opening ---"
[[ "$(sed -n 2p "$SKILL_MD" 2>/dev/null)" == "name: $SKILL" ]] && ok "name matches folder" || bad "name line: $(sed -n 2p "$SKILL_MD" 2>/dev/null)"
sed -n 3p "$SKILL_MD" 2>/dev/null | grep -Eq '^description: Use when ' && ok "description starts 'Use when '" || bad "description line: $(sed -n 3p "$SKILL_MD" 2>/dev/null)"
grep -q '^---$' "$SKILL_MD" 2>/dev/null && ok "frontmatter closes" || bad "frontmatter never closes with ---"

# --- structural: every references/ link resolves ---
refs_ok=1
while IFS= read -r ref; do
  if [[ -f "$SKILL_DIR/$ref" ]]; then ok "reference resolves: $ref"; else bad "reference missing: $ref"; refs_ok=0; fi
done < <(grep -vE 'in `leo-|→' "$SKILL_MD" | grep -o 'references/[A-Za-z0-9_./-]*\.md' | sort -u)
[[ $refs_ok -eq 1 ]] && ok "all references resolve" || bad "one or more references missing"

# --- docs governance: raw_sources/ exists as the source of truth ---
[[ -d "$SKILL_DIR/../../../../docs/raw_sources" ]] && ok "docs/raw_sources/ exists" || bad "docs/raw_sources/ missing"

# --- the skill references the curate-wiki command as the wiki mechanism ---
grep -q 'leo-curate-wiki' "$SKILL_MD" && ok "references leo-curate-wiki as wiki mechanism" || bad "does not reference leo-curate-wiki"

# --- the skill references raw_sources as source of truth ---
grep -q 'docs/raw_sources' "$SKILL_MD" && ok "references docs/raw_sources as source of truth" || bad "does not reference docs/raw_sources"

echo "$SKILL eval: pass=$PASS fail=$FAIL"
exit $FAIL
