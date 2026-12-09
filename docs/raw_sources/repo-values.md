# Repo values (the vocabulary keys)

The plugin carries no repo names. A repo states its values in two homes: the few keys every session needs as `- **Key:** value` lines under `## Orchestrator` in its instructions file (`AGENTS.md`, else `CLAUDE.md`), and every other key in `.claude/repo-values.json`, a flat `{"Key": "value"}` map that is not loaded into context. The instructions file wins when both define a key; `scripts/setup/leo-setup.py` keeps a key where it already lives and writes new keys to the JSON file. The concepts, their keys, examples and policy keys are in the `leo-composition-root-repo-concepts` skill (`plugins/leo-constitution/skills/leo-composition-root-repo-concepts/references/concepts.md`); a skill whose purpose needs an undefined key stops, asks once and saves the answer there. `plugins/leo-guardians/hooks/leo-lib.sh` reads the keys (`leo_repo_value`, `leo_repo_token`, `leo_repo_list`); an unset optional key leaves hooks inert.

Every key the agents, hooks and skills read is a row in the concept table; a skill that needs a new one adds its row in the same change (`tests/run.sh` fails on a cited key that has no row).

Personal values (AWS read-only profile and region, personal stage names, `LEO_PROD_HOST_PATTERN`) live in the user's personal memory or `~/.claude/settings.json`, not in a repo.

## Example: a small app repo (Cinema Milano)

What a repo that used to carry its own overlay now states in its CLAUDE.md:

```
## Orchestrator
- **Base branch:** master
- **Module root:** src/lib
- **Server functions folder:** src/server
- **Import alias:** #/
- **Package manager:** pnpm
- **Analytics:** PostHog (keys in .env; the dev server returns 500 without them)
- **Worktrees folder:** .claude/worktrees (copy .env and .env.local into a new worktree, then install)
```
