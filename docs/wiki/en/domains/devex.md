# DevEx

DevEx improves the agents themselves and the health of the codebase. It turns review comments into rules, finds rules a linter could enforce, folds rule collections into skills, trims text, and audits sessions for questions the agent should stop asking.

## What it does

The agents get better when their rules get better. DevEx is the role that edits the rules: it adds a rule to the right skill, places a new skill in the right plugin, and checks that a skill is generic enough for every repo. It also looks at the codebase from outside the product work, at monorepo health, clutter and analytics tracking. A separate read-only reviewer checks its bulk edits for leftovers.

## How it is built

The DevEx plugin has eight skills, named `leo-dev-ex-` plus the job:

| Job | What it does |
|---|---|
| Add skills to organization | The single knowledge-entry door, with four modes by input type: places a skill in the right plugin and role, folds a rule corpus into references, extracts knowledge from an external package by reformulating it with attribution, adds one rule as one bullet, including from PR review comments |
| Find enforcement opportunities | Finds rules a lint rule or hook could enforce; reports only |
| Skill policy and exec refactor | Moves mechanics out of a skill's rules file ([Policy and mechanism](../concepts/policy-and-mechanism.md)) |
| Cut text | Shortens text without losing a fact |
| Session prompt audit | Finds prompts the user always answers the same way |
| Command to skill alias | Turns a command into a skill plus an alias command |
| Monorepo health check | Typechecking, dependency resolution, lockfiles, workspace exports |
| Repo declutter cleanup | Scouts find clutter, you pick, and small verified batches land through a draft PR |
| Analytics tracking audit | Plans, implements or audits product analytics for a flow |

Two agents do the work. The DevEx agent edits; the DevEx reviewer only reads, searching for leftover or disguised instances after a bulk rewrite.

## Flows

### A review comment becomes a rule
1. The leo-dev-ex-add-skills-to-organization skill, in single-rule mode, picks the target skill and section, and shows a dry run.
2. It edits the plugin source and the repo's copy, and never commits.
3. If a machine can check the rule, the enforcement skill proposes a lint rule ([Lint and enforcement](../infrastructure/lint-and-enforcement.md)).

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-dev-ex/agents/` and `plugins/leo-dev-ex/skills/`: the two agents and their skills
- `docs/raw_sources/coverage/` and `docs/raw_sources/personal-import/`: rule collections that were folded in
