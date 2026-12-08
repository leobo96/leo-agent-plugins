#!/usr/bin/env bash
# Eval for leo-librarian-curate-wiki — SKILL.md frontmatter, references resolution, script syntax.
# Run standalone: bash this file from any cwd.
set -u

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$HERE/.." && pwd)"
SKILL="leo-librarian-curate-wiki"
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

# --- viewer template: present, never overwrites, reads INDEX_FILE, renders mermaid ---
SPA="$SKILL_DIR/assets/wiki-spa.html"
[[ -s "$SPA" ]] && ok "viewer template present" || bad "assets/wiki-spa.html missing"
grep -q 'const INDEX_FILE = ' "$SPA" 2>/dev/null && ok "viewer has INDEX_FILE" || bad "viewer lacks INDEX_FILE"
grep -q 'language-mermaid' "$SPA" 2>/dev/null && ok "viewer renders mermaid" || bad "viewer does not render mermaid"
grep -q 'id="wiki-pages">{}</script>' "$SPA" 2>/dev/null && ok "viewer has the embedded-pages slot" || bad "viewer lacks the embedded-pages slot"
grep -q '/\* wiki-fonts \*/' "$SPA" 2>/dev/null && ok "viewer has the fonts slot" || bad "viewer lacks the fonts slot"
for f in source-serif-4-latin-opsz-normal.woff2 source-serif-4-latin-opsz-italic.woff2 OFL.txt; do
  [[ -s "$SKILL_DIR/assets/fonts/$f" ]] && ok "font asset present: $f" || bad "font asset missing: $f"
done
grep -q 'TL;DR' "$SKILL_MD" && bad "SKILL.md still asks for a TL;DR label" || ok "page contract uses a standfirst"
TMP_WIKI="$(mktemp -d)"; mkdir -p "$TMP_WIKI/concepts"
printf '# Wiki\n\n## Concepts\n1. [A](concepts/a.md)\n' > "$TMP_WIKI/README.md"
printf '# A\n\nHas </script> text.\n' > "$TMP_WIKI/concepts/a.md"
if python3 "$SKILL_DIR/scripts/leo-build-wiki-viewer.py" "$TMP_WIKI" >/dev/null; then
  grep -q '"concepts/a.md"' "$TMP_WIKI/index.html" && ok "build embeds nested pages" || bad "build did not embed concepts/a.md"
  [[ "$(grep -c '</script>' "$TMP_WIKI/index.html")" == "$(grep -c '</script>' "$SPA")" ]] && ok "embedded </script> is escaped" || bad "embedded </script> breaks out of the JSON slot"
  [[ "$(grep -o '@font-face' "$TMP_WIKI/index.html" | wc -l | tr -d ' ')" == "2" ]] && ok "build embeds both font faces" || bad "build did not embed the font faces"
  grep -q 'wiki-fonts \*/' "$TMP_WIKI/index.html" && bad "fonts slot left unfilled" || ok "fonts slot filled"
else bad "build script failed on a sample wiki"; fi
python3 "$SKILL_DIR/scripts/leo-build-wiki-viewer.py" "$TMP_WIKI" --language Italian >/dev/null 2>&1
grep -q '<html lang="it">' "$TMP_WIKI/index.html" && grep -q '"copy": "Copia"' "$TMP_WIKI/index.html" && ok "build localizes the viewer labels" || bad "build ignored --language Italian"
grep -q '"alternates": \[\]' "$TMP_WIKI/index.html" && ok "no translation folder means no language toggle" || bad "alternates listed without a translation folder"
mkdir -p "$TMP_WIKI/en/concepts"; printf '# Wiki\n\n## Concepts\n1. [A](concepts/a.md)\n' > "$TMP_WIKI/en/README.md"; printf '# A\n' > "$TMP_WIKI/en/concepts/a.md"
python3 "$SKILL_DIR/scripts/leo-build-wiki-viewer.py" "$TMP_WIKI" --language Italian >/dev/null 2>&1
grep -q '"alternates": \["en"\]' "$TMP_WIKI/index.html" && grep -q '"en/concepts/a.md"' "$TMP_WIKI/index.html" && ok "a <code>/ folder becomes a language the viewer can toggle to" || bad "translation folder not detected"
python3 "$SKILL_DIR/scripts/leo-build-wiki-viewer.py" "$TMP_WIKI" --index-file MISSING.md >/dev/null 2>&1 && bad "build accepts a missing index file" || ok "build refuses a missing index file"
rm -rf "$TMP_WIKI"

echo "$SKILL eval: pass=$PASS fail=$FAIL"
exit $FAIL
