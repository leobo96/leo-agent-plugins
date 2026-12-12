# sourced by tests/run.sh; uses its helpers and variables
echo "== references resolve"
for file in "${LEO_SKILL_FILES[@]}"; do
  dir="$(dirname "$file")"
  while read -r ref; do
    [[ -f "$dir/$ref" ]] || bad "$(basename "$dir"): points at $ref, which does not exist in the skill"
  done < <(grep -vE 'in `leo-|→|plugins/' "$file" | grep -o 'references/[A-Za-z0-9_./-]*\.md' | sort -u)
done
ok

echo "== skills do not read another skill's files"
skill_names="$(for file in "${LEO_SKILL_FILES[@]}"; do basename "$(dirname "$file")"; done | paste -sd'|' -)"
for file in "${LEO_SKILL_FILES[@]}"; do
  dir="$(dirname "$file")"; self="$(basename "$dir")"
  # leo-copywriter-copy-builder reads the reviewer's claim-ledger and anti-slop
  # references on purpose: one home for the pair's shared rules, in the reviewer.
  [[ "$self" == leo-dev-ex-* || "$self" == leo-copywriter-copy-builder || "$dir" != */skills/* ]] && continue
  while IFS= read -r hit; do
    [[ "$hit" == "$self" ]] || bad "$self: reads another skill's files ($hit)"
  done < <(grep -rhoE "(^|[^[:alnum:]-])($skill_names)(\`)?[^[:alnum:]\n]{1,6}(\`)?(references|scripts)/[A-Za-z0-9_./-]+|skills/($skill_names)/[A-Za-z0-9_./-]+" "$dir" --include=*.md | grep -oE "$skill_names" | head -1)
done
ok
