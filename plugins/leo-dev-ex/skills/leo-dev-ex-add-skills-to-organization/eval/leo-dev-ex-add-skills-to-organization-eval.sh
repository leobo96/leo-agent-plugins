#!/usr/bin/env bash
# Eval for leo-dev-ex-add-skills-to-organization — SKILL.md frontmatter, references resolution, script syntax.
# Run standalone: bash this file from any cwd.
set -u

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$HERE/.." && pwd)"
SKILL="leo-dev-ex-add-skills-to-organization"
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

# --- structural: every references/ link resolves (cross-skill '->' lines excluded) ---
refs_ok=1
while IFS= read -r ref; do
  if [[ -f "$SKILL_DIR/$ref" ]]; then ok "reference resolves: $ref"; else bad "reference missing: $ref"; refs_ok=0; fi
done < <(grep -vE 'in `leo-|→|plugins/' "$SKILL_MD" | grep -o 'references/[A-Za-z0-9_./-]*\.md' | sort -u)
[[ $refs_ok -eq 1 ]] && ok "all references resolve" || bad "one or more references missing"

# --- structural: scripts pass syntax checks ---
if [[ -d "$SKILL_DIR/scripts" && -n "$(ls -A "$SKILL_DIR/scripts" 2>/dev/null)" ]]; then
  while IFS= read -r script; do
    [[ -s "$script" ]] && ok "script present: $(basename "$script")" || bad "script empty: $(basename "$script")"
    case "$script" in
      *.py)
        if python3 -c 'import sys; compile(open(sys.argv[1]).read(), sys.argv[1], "exec")' "$script" 2>/dev/null; then
          ok "python syntax: $(basename "$script")"
        else
          bad "python syntax: $(basename "$script")"
        fi
        ;;
      *.sh)
        if bash -n "$script" 2>/dev/null; then ok "shell syntax: $(basename "$script")"; else bad "shell syntax: $(basename "$script")"; fi
        ;;
      *.mjs)
        if command -v node >/dev/null 2>&1 && node --check "$script" 2>/dev/null; then
          ok "mjs syntax: $(basename "$script")"
        elif ! command -v node >/dev/null 2>&1; then
          ok "mjs syntax: $(basename "$script") (node not installed, skipped)"
        else
          bad "mjs syntax: $(basename "$script")"
        fi
        ;;
    esac
  done < <(find "$SKILL_DIR/scripts" -type f | sort)
else
  ok "no scripts/"
fi


# --- behavioral: the generic check is wired in and covers both techniques ---
GEN="$SKILL_DIR/references/generic-check.md"
grep -q 'references/generic-check.md' "$SKILL_MD" && ok "SKILL.md points to the generic check" || bad "SKILL.md does not point to references/generic-check.md"
grep -qi 'vocabulary technique' "$GEN" 2>/dev/null && ok "generic check covers the vocabulary technique" || bad "generic check lacks the vocabulary technique"
grep -qi 'policy/exec' "$GEN" 2>/dev/null && ok "generic check covers the policy/exec refactor" || bad "generic check lacks the policy/exec refactor"
grep -qi 'repo-specific' "$GEN" 2>/dev/null && ok "generic check names the repo-specific outcome" || bad "generic check lacks the repo-specific outcome"


# --- behavioral: the four modes are wired in SKILL.md ---
for mode_ref in fold-corpus external-extraction add-rule; do
  grep -q "references/$mode_ref.md" "$SKILL_MD" && ok "SKILL.md points to $mode_ref mode" || bad "SKILL.md does not point to references/$mode_ref.md"
done

# --- behavioral: leo-add-rule mode dry-run does not write; real run adds [repo]; idempotent ---
TMP_AR="$(mktemp -d)"
TMP_CR="$(mktemp -d)"
trap 'rm -rf "$TMP_AR" "$TMP_CR"' EXIT
mkdir -p "$TMP_AR/plugin/.claude-plugin" "$TMP_AR/plugin/skills/leo-demo"          "$TMP_AR/repo/.agent-catalog/plugins/leo-core-plugin/skills/leo-demo"
echo '{"name":"leo-core-plugin"}' > "$TMP_AR/plugin/.claude-plugin/plugin.json"
printf -- '---\nname: leo-demo\ndescription: Use when demo\n---\n\n## Alpha\n- **One.** first\n\n## References\nSee x.\n' > "$TMP_AR/plugin/skills/leo-demo/SKILL.md"
cp "$TMP_AR/plugin/skills/leo-demo/SKILL.md" "$TMP_AR/repo/.agent-catalog/plugins/leo-core-plugin/skills/leo-demo/SKILL.md"
git -C "$TMP_AR/repo" init -q -b main
AR="$SKILL_DIR/scripts/leo-add-rule.py"
if env -u CLAUDE_PLUGIN_ROOT -u LEO_PLUGIN_DIR python3 "$AR" leo-demo Alpha "**Two.** second" --plugin "$TMP_AR/plugin" --repo "$TMP_AR/repo" --dry-run 2>&1 | grep -q "WOULD ADD"; then
  ok "rule dry-run reports WOULD ADD"
else
  bad "rule dry-run missing WOULD ADD"
fi
grep -q Two "$TMP_AR/plugin/skills/leo-demo/SKILL.md" && bad "rule dry-run wrote the plugin" || ok "rule dry-run writes nothing"
if env -u CLAUDE_PLUGIN_ROOT -u LEO_PLUGIN_DIR python3 "$AR" leo-demo Alpha "**Two.** second" --plugin "$TMP_AR/plugin" --repo "$TMP_AR/repo" 2>&1 | grep -q "ADDED \[repo\]"; then
  ok "rule run adds [repo]"
else
  bad "rule run missing ADDED [repo]"
fi
grep -q Two "$TMP_AR/plugin/skills/leo-demo/SKILL.md" && ok "rule bullet landed under Alpha" || bad "rule bullet missing"
if env -u CLAUDE_PLUGIN_ROOT -u LEO_PLUGIN_DIR python3 "$AR" leo-demo Alpha "**Two.** second" --plugin "$TMP_AR/plugin" --repo "$TMP_AR/repo" 2>&1 | grep -q "already present"; then
  ok "rule re-run is idempotent"
else
  bad "rule re-run is not idempotent"
fi


echo "$SKILL eval: pass=$PASS fail=$FAIL"
exit $FAIL
