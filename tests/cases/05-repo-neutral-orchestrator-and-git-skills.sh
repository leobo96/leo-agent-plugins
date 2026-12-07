# sourced by tests/run.sh; uses its helpers and variables
echo "== repo-neutral orchestrator and git skills"
for file in "$ROOT/agents/leo-orchestrator-plan.md" "$(sk leo-git-flow-release)/SKILL.md" "$(sk leo-persisted-schema-migration)/SKILL.md"; do
  grep -n -iE 'plannix|apps/web|apps/plannix|staging|origin/dev' "$file" >/dev/null && bad "$(basename "$(dirname "$file")")/$(basename "$file"): repo-specific literal (plannix, apps/web, apps/plannix, staging, origin/dev)"
done; ok
