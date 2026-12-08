# sourced by tests/run.sh; uses its helpers and variables
echo "== instructions-file lookup (AGENTS.md, then CLAUDE.md)"
LK() { (. "$ROOT/hooks/leo-lib.sh" && "$@"); }
mkrepo() { local d="$WORK/lk-$1"; mkdir -p "$d/.claude"; git -C "$d" init -q -b main; printf '%s' "$d"; }
orch() { printf '# Repo\n\n## Orchestrator\n%s\n' "$1"; }

d=$(mkrepo only-claude); orch '- **Base branch:** trunk' > "$d/CLAUDE.md"
check "CLAUDE.md alone still works" "$(LK leo_repo_token 'Base branch' "$d")" "trunk"

d=$(mkrepo only-agents); orch '- **Base branch:** trunk' > "$d/AGENTS.md"
check "AGENTS.md alone is read" "$(LK leo_repo_token 'Base branch' "$d")" "trunk"

d=$(mkrepo both); orch '- **Base branch:** alpha' > "$d/AGENTS.md"; orch '- **Base branch:** beta' > "$d/CLAUDE.md"
check "AGENTS.md wins over CLAUDE.md" "$(LK leo_repo_token 'Base branch' "$d")" "alpha"

d=$(mkrepo agents-no-section); printf '# Repo\n\nNothing here.\n' > "$d/AGENTS.md"; orch '- **Base branch:** beta' > "$d/CLAUDE.md"
check "falls through to CLAUDE.md when AGENTS.md has no Orchestrator section" "$(LK leo_repo_token 'Base branch' "$d")" "beta"

d=$(mkrepo na-wins); orch '- **Tracker:** n/a - none' > "$d/AGENTS.md"; printf '{"Tracker":"linear"}\n' > "$d/.claude/repo-values.json"
check "n/a in AGENTS.md keeps the key unset despite the JSON value" "$(LK leo_repo_value Tracker "$d" || true)" ""

d=$(mkrepo symlink); orch '- **Environments:** `dev` `prod`' > "$d/AGENTS.md"; ln -s AGENTS.md "$d/CLAUDE.md"
check "symlinked CLAUDE.md lists each token once" "$(LK leo_repo_list Environments "$d" | tr '\n' ' ')" "dev prod "
check "instruction files dedupe a symlink pair" "$(LK leo_instruction_files "$d" | wc -l | tr -d ' ')" "1"
check "leo_claude_md alias still answers" "$(LK leo_claude_md "$d" | wc -l | tr -d ' ')" "1"

echo "== docs name the instructions file, not only CLAUDE.md"
stale=$(grep -rnE 'CLAUDE\.md.{0,4}## Orchestrator|## Orchestrator.{0,12}CLAUDE\.md' "$SRC/plugins" "$SRC/docs/raw_sources" "$SRC/scripts" "$SRC/tests" 2>/dev/null | grep -v 'AGENTS\.md' | grep -vE 'docs/raw_sources/superpowers/|CHANGELOG|tests/cases/28-' | cut -d: -f1 | sed "s|$SRC/||" | sort -u | tr '\n' ' ')
check "every Orchestrator citation of CLAUDE.md also names AGENTS.md" "$stale" ""
