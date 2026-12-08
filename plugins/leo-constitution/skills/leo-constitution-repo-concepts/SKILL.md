---
name: leo-constitution-repo-concepts
description: Use when a skill or agent names a repo-specific concept such as the base branch, tracker, error-monitoring tool, typecheck command or a policy key, or when a key it needs is not defined in the repo's CLAUDE.md.
---

# Vocabulary

Skills in this plugin name concepts (`Base branch`, `Tracker`, `Typecheck command`), never products (Linear, Sentry, pnpm, `staging`). The repo binds each concept to its own tool or value once, so the same skill works in any repo. `references/concepts.md` lists every concept, its key, an example and who reads it.

## Where a value comes from
1. The `## Orchestrator` section of the repo's instructions file (`AGENTS.md`, else `CLAUDE.md`), as `- **Key:** value` lines, for the few keys every session needs. Then `.claude/repo-values.json`, a flat `{"Key": "value"}` map for the rest, read on demand and not loaded into context. The instructions file wins when both define a key. `hooks/leo-lib.sh` reads both (`leo_repo_value`, `leo_repo_token`, `leo_repo_list`); `scripts/setup/leo-setup.py` writes both.
2. A personal preference (saved memory or the personal CLAUDE.md) for personal values such as a read-only cloud profile or the base branch. It wins over the repo for those.
3. Nothing: the protocol below.

## A key is undefined
Never guess a tool, a branch or a command from habit.
- **The invoked skill's purpose needs it** (the triage skill needs `Error monitoring`, a git-flow skill needs `Base branch`): stop. Look for evidence in the repo (lockfile, workflows, remote branches, config), then ask once with AskUserQuestion: 2-4 candidate values with the best-evidenced first, plus Other. Include where to save in the same ask: the repo's vocabulary (a key already in the instructions file's `## Orchestrator` is updated there; a new key goes to `.claude/repo-values.json`, created if missing) or personal memory (not committed; the default for personal values such as a cloud profile or a personal base-branch preference). Save it there and carry on.
- **The key only gates an optional step** (`Integration branch` for the back-port, `Release branch` for promotion): the capability is off. Skip the step and say so in one line.
- **Policy keys** (`references/concepts.md` → Policy keys) always have a default; never ask.
- **Headless run** (no one to ask): list the key under OPEN_QUESTIONS in the final report and skip only the step that needs it.

## Writing a skill against the vocabulary
- Name the concept by its key in backticks. Put examples in the concept table, not in the skill.
- Open the skill with the keys it needs in one line, so the protocol above can run before any work.
- A repo-specific skill or reference only holds values and rules the vocabulary cannot express. Values go in the repo's vocabulary, in `.claude/repo-values.json` or in its overlay skill; a rule that two repos would share goes in the generic skill.
- A skill that needs a concept not in the table adds its row in the same change. Add a concept when a second skill needs it.
- Generic skills name no product. The regression suite scans every generic skill for product names.