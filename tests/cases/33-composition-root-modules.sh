# sourced by tests/run.sh; uses its helpers and variables
echo "== composition root binds every module plugins depend on"
MOD="$SRC/plugins/leo-composition-root/skills/leo-composition-root/references/modules.md"
bound=$(grep -oE '^\| `[a-z-]+` \|' "$MOD" | grep -oE '[a-z-]+' | sort -u)
used=$(grep -rhoE 'the `[a-z-]+` module' "$SRC/plugins" --include=*.md 2>/dev/null | grep -v leo-composition-root | grep -oE '`[a-z-]+`' | tr -d '`' | sort -u)
unbound=$(comm -13 <(printf '%s\n' "$bound") <(printf '%s\n' "$used") | tr '\n' ' ')
check "every module a plugin names is bound in the composition root" "$unbound" ""
missing_impl=$(grep -oE '(agent|skill) `leo-[a-z0-9-]+`' "$MOD" | grep -oE 'leo-[a-z0-9-]+' | sort -u | while IFS= read -r n; do
  find "$SRC/plugins" \( -path "*/skills/$n" -o -path "*/commands/$n" -o -path "*/agents/$n.md" \) -print -quit | grep -q . || printf '%s ' "$n"
done)
check "every implementation the composition root names exists" "$missing_impl" ""
nodeps=$(for p in "$SRC"/plugins/leo-*; do n="$(basename "$p")"; find "$p" \( -path "*/skills/$n-dependencies" -o -path "*/commands/$n-dependencies" \) -print -quit | grep -q . || printf '%s ' "$n"; done)
check "every plugin has a dependencies skill" "$nodeps" ""
bad_mods=$(for f in "$SRC"/plugins/*/skills/*-dependencies/SKILL.md "$SRC"/plugins/*/commands/*-dependencies/SKILL.md; do [[ -f "$f" ]] || continue; for m in $(grep -oE '^\| `[a-z-]+` \|' "$f" | grep -oE '[a-z-]+'); do grep -qE "^\| \`$m\` \|" "$MOD" || printf '%s:%s ' "$(basename "$(dirname "$f")")" "$m"; done; done)
check "every module a dependencies skill lists is bound" "$bad_mods" ""
ok
