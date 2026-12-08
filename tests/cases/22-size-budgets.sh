# sourced by tests/run.sh; uses its helpers and variables
echo "== size budgets"
check "every skill description stays under 300 characters" "$(for f in "${LEO_SKILL_FILES[@]}"; do sed -n 3p "$f" | awk -v n="$(basename "$(dirname "$f")")" 'length($0) > 313 {print n}'; done | tr '\n' ' ')" ""
check "every leo SKILL.md stays under 9.5 KB" "$(for f in "${LEO_SKILL_FILES[@]}"; do [[ $(wc -c < "$f") -gt 9728 ]] && basename "$(dirname "$f")"; done | tr '\n' ' ')" ""
