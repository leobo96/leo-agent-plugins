# sourced by tests/run.sh; uses its helpers and variables
echo "== agents listed in docs/raw_sources/skills.md"
for file in "$ROOT"/agents/*.md; do
  grep -q "$(basename "$file" .md)" "$SRC/docs/raw_sources/skills.md" || bad "$(basename "$file" .md): not listed in docs/raw_sources/skills.md"
done; ok
