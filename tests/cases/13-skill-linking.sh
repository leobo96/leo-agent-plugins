# sourced by tests/run.sh; uses its helpers and variables
echo "== skill linking"
MREPO="$WORK/mrepo"; mkdir -p "$MREPO/.agent-catalog/skills/alpha"; cd "$MREPO" || exit 1
git init -q -b main; echo '{"dependencies":{"zod":"4"}}' > package.json
export CLAUDE_PROJECT_DIR="$MREPO"
bash "$SRC/scripts/setup/leo-link-team-skills.sh" >/dev/null 2>&1
[[ -L "$MREPO/.claude/skills/alpha" ]] && ok || bad "link-team-skills should symlink .agent-catalog/skills/alpha"
mkdir -p "$MREPO/.agent-catalog/plugins/leo-core-plugin/skills/leo-beta"
bash "$SRC/scripts/setup/leo-link-team-skills.sh" >/dev/null 2>&1
[[ -L "$MREPO/.claude/skills/leo-beta" && -d "$MREPO/.claude/skills/leo-beta" ]] && ok || bad "link-team-skills should link vendored plugin skills"
cd "$ROOT" || exit 1
