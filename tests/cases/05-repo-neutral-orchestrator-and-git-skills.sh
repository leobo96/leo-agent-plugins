# sourced by tests/run.sh; uses its helpers and variables
echo "== repo-neutral orchestrator and git skills"
for file in "$ROOT/agents/leo-tech-lead.md" "$(sk leo-platform-git-flow-release)/SKILL.md" "$(sk leo-platform-persisted-schema-migration)/SKILL.md"; do
  grep -n -iE 'plannix|apps/web|apps/plannix|staging|origin/dev' "$file" >/dev/null && bad "$(basename "$(dirname "$file")")/$(basename "$file"): repo-specific literal (plannix, apps/web, apps/plannix, staging, origin/dev)"
done; ok
