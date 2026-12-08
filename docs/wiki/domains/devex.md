# DevEx (leo-dev-ex)

**TL;DR:** DevEx improves the agents themselves and the health of the codebase: it turns review comments into rules, finds rules a linter could enforce, folds rule corpora into skills, trims text and audits sessions for questions the agent should stop asking.

## What it does

The agents get better when their rules get better. DevEx is the role that edits the rules: it adds a rule to the right skill, places a new skill in the right plugin, and checks that a skill is generic enough for every repo. It also looks at the codebase from outside the product work: monorepo health, clutter, analytics tracking. A separate read-only reviewer checks its bulk edits for leftovers.

## How it is built

| Skill | Purpose |
|---|---|
| `leo-dev-ex-add-rule` | one rule as one bullet in the right skill; also turns PR review comments into rules |
| `leo-dev-ex-add-skill-to-organization` | assign a skill to its plugin and role; checks it is generic first |
| `leo-dev-ex-fold-corpus-rules` | fold a corpus of rules into skill references as generic rule docs |
| `leo-dev-ex-find-enforcement-opportunities` | rules a Grit rule or hook could enforce; report only |
| `leo-dev-ex-skill-policy-exec-refactor` | move mechanics out of `SKILL.md` ([Policy and mechanism](../concepts/policy-and-mechanism.md)) |
| `leo-dev-ex-cut-text` | shorten text without losing a fact |
| `leo-dev-ex-session-prompt-audit` | find prompts the user always answers the same way |
| `leo-dev-ex-command-to-skill-alias` | turn a command into a skill plus an alias command |
| `leo-dev-ex-monorepo-health-check` | typecheck, dependency resolution, lockfiles, workspace exports |
| `leo-dev-ex-repo-declutter-cleanup` | scouts find, you pick, small verified batches through a draft PR |
| `leo-dev-ex-analytics-tracking-audit` | plan, implement or audit product analytics for a flow |

Agents: `leo-dev-ex` and `leo-dev-ex-reviewer` (read-only, greps for leftover or disguised instances after a bulk rewrite).

## Flows

**A review comment becomes a rule:** `leo-dev-ex-add-rule` picks the target skill and section, shows a dry run, edits the plugin source and the repo copy, never commits. If a machine can check it, `leo-dev-ex-find-enforcement-opportunities` proposes a Grit rule ([Lint and enforcement](../infrastructure/lint-and-enforcement.md)).

## Where the code lives

*Verify against the live tree; this may be stale.*
- `plugins/leo-dev-ex/agents/`, `plugins/leo-dev-ex/skills/` (11 skills)
- Raw sources: `docs/raw_sources/coverage/`, `docs/raw_sources/personal-import/` (corpora that were folded)
