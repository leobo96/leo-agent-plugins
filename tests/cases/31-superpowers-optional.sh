# sourced by tests/run.sh; uses its helpers and variables
echo "== superpowers skills are optional (each mention points at the stand-ins)"
missing=$(grep -rlE 'superpowers:' "$SRC/plugins" 2>/dev/null | grep -vE '/evals/|leo-shared-superpowers-stand-ins/' | while IFS= read -r file; do grep -qE 'leo-shared-superpowers-stand-ins|leo-router|the registry' "$file" || printf '%s ' "${file#"$SRC"/}"; done)
check "every file naming a superpowers skill also names the stand-ins skill or the registry that resolves it" "$missing" ""
