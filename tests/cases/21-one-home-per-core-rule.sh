# sourced by tests/run.sh; uses its helpers and variables
echo "== one home per core rule"
check "plan-before-code small-change text lives only in the core, not in skills" "$(grep -rl 'at most 3 files' "$ROOT"/skills | wc -l | tr -d ' ')" "0"
check "core does not tell every session to load three skills" "$(grep -c 'Load skills `leo-product-eng-coding-principles`' "$ROOT/rules/leo-constitution.md" 2>/dev/null || echo 0)" "0"
check "coder agents do not restate the spec-run rule (it lives in leo-product-eng-coder-spec-driven)" "$(grep -l 'at most 2 workers' "$ROOT"/agents/leo-*-coder.md | wc -l | tr -d ' ')" "0"
check "no skill says coders never run Playwright" "$(grep -Rli 'coders never run' "$ROOT"/skills "$SRC/docs/raw_sources/skills.md" | wc -l | tr -d ' ')" "0"
