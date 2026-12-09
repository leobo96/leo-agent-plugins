# sourced by tests/run.sh; uses its helpers and variables
echo "== composition root: modules are plugins"
MOD="$SRC/plugins/leo-composition-root/skills/leo-composition-root/references/modules.md"
plugins=$(ls "$SRC/plugins" | grep '^leo-' | sort)
described=$(grep -oE '^## `leo-[a-z-]+`' "$MOD" | grep -oE 'leo-[a-z-]+' | sort)
check "every plugin is described in the composition root" "$(comm -23 <(printf '%s\n' "$plugins") <(printf '%s\n' "$described") | tr '\n' ' ')" ""
named=$(grep -rhoE '`leo-[a-z-]+` module' "$SRC/plugins" --include=*.md 2>/dev/null | grep -oE 'leo-[a-z-]+' | sort -u)
check "every module a plugin names is a plugin" "$(comm -13 <(printf '%s\n' "$plugins") <(printf '%s\n' "$named") | tr '\n' ' ')" ""
bad_short=$(grep -rhoE '`leo-[a-z-]+` module \([a-z0-9/-]+\)' "$SRC/plugins" --include=*.md 2>/dev/null | sort -u | while IFS= read -r m; do
  plugin=$(printf '%s' "$m" | grep -oE 'leo-[a-z-]+' | head -1); short=$(printf '%s' "$m" | sed -E 's/.*\(([a-z0-9/-]+)\)/\1/')
  for cand in "$plugin-$short" "$short"; do
    find "$SRC/plugins/$plugin" \( -path "*/skills/$cand" -o -path "*/commands/$cand" -o -path "*/agents/$cand.md" \) -print -quit 2>/dev/null | grep -q . && continue 2
  done
  printf '%s ' "$m"
done)
check "every skill or agent named in parentheses exists in its module" "$bad_short" ""
nodeps=$(for p in "$SRC"/plugins/leo-*; do n="$(basename "$p")"; find "$p" \( -path "*/skills/$n-dependencies" -o -path "*/commands/$n-dependencies" \) -print -quit | grep -q . || printf '%s ' "$n"; done)
check "every plugin has a dependencies skill" "$nodeps" ""
bad_dep=$(for f in "$SRC"/plugins/*/skills/*-dependencies/SKILL.md "$SRC"/plugins/*/commands/*-dependencies/SKILL.md; do [[ -f "$f" ]] || continue; for m in $(grep -oE '^\| `leo-[a-z-]+` \|' "$f" | grep -oE 'leo-[a-z-]+'); do [[ -d "$SRC/plugins/$m" ]] || printf '%s:%s ' "$(basename "$(dirname "$f")")" "$m"; done; done)
check "every module a dependencies skill lists is a plugin" "$bad_dep" ""
ok
