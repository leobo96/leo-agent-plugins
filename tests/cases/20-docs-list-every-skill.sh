# sourced by tests/run.sh; uses its helpers and variables
echo "== docs list every skill"
for skilldir in "${LEO_SKILL_DIRS[@]}"; do
  skillname="$(basename "$skilldir")"
  cat "$SRC/docs/raw_sources/skills.md" "$SRC/docs/raw_sources/layout.md" | grep -q "$skillname" && ok || bad "docs/raw_sources/skills.md does not mention skill $skillname"
done
