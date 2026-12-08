# Policy and mechanism: how a skill is shaped

**TL;DR:** every skill keeps its rules in `SKILL.md` and its commands, flags and scripts in `references/` and `scripts/`, so a change to the standard and a change to the tooling never share a diff.

## What it does

A skill is a set of instructions an agent loads when a situation matches its description. Over time two kinds of change hit the same file: "the rule changed" (a new standard) and "the command changed" (a new flag, a renamed tool). Mixing them made skills long, hard to review and easy to break silently. The repo answers with one rule: **a rule and the command that implements it never live in the same file.**

There are three kinds of skill, and each has a fixed skeleton:

| Kind | Purpose | Shape |
|---|---|---|
| Rules | Always-apply conventions (TypeScript, zod, React) | Topic, one-line scope, bullets of "rule, why, how to check" |
| Procedure | Do X in order (ship, CI fix) | Preconditions, guard rails, numbered steps, report format |
| Audit | Read-only report (convention audit, test-suite audit) | Scope, numbered checks with evidence, report format; never edits |

## How it is built

```mermaid
flowchart LR
  desc["description: Use when …"] --> skill["SKILL.md<br/>policy: rules, consent, output contract"]
  skill -->|points to| refs["references/*.md<br/>mechanism: commands in order"]
  skill -->|points to| scripts["scripts/*<br/>mechanism: testable code"]
  scripts --> evals["eval/*-eval.sh<br/>syntax + behavior checks"]
```

- **Why split.** A policy edit cannot break tooling, and a tooling edit cannot quietly change what the agent may do. The always-loaded part gets smaller: the CI failure fixer went from 9.6 KB to 5.5 KB when its commands moved out. A script also fails loudly with an exit code, where an inline command fails silently.
- **Rule of thumb.** If you can write it as a rule, it goes in `SKILL.md`. If it is a command, flag, query or id, it goes in `references/` or `scripts/`.
- **Scripts travel with the skill.** A script lives in `skills/<name>/scripts/`, not in a shared `bin/`, so its path is relative to the skill and works the same in every harness.
- **One home per rule.** When two files seem to need the same rule, one of them should be a pointer. A test checks the core rules.
- **Frontmatter is strict.** `name` matches the folder; `description` starts with "Use when" and is never quoted, so a colon in it gets reworded.
- **Size.** About 100 lines per `SKILL.md`; long or conditional material moves to `references/`, one level deep.

## Flows

**Adding a skill**
1. Pick the kind and copy its skeleton (`docs/raw_sources/contributing/skill-skeletons.md`).
2. Write `SKILL.md`; move commands to `references/` or `scripts/`.
3. Add the skill to `docs/raw_sources/skills.md`, an `eval/` script and `evals/<skill>-fires|skips` cases.
4. Run `bash tests/run.sh`.

**Refactoring an old skill** uses `leo-dev-ex-skill-policy-exec-refactor`, which moves mechanics out without changing the rules.

**What a stress test found.** The 2026-11-30 audit read the core skills and found rules stated twice and disagreeing (comment rules, abstraction thresholds, plan-before-code wording). Those conflicts are why "one home per rule" became a test.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `ARCHITECTURE.md` § Decision 1 and 2: the reasoning in full
- `plugins/leo-qa/skills/leo-qa-ci-failure-fixer/`: the reference example (policy, three references, one script)
- `tests/cases/01-skills-frontmatter-leo-and-leo-plannix.sh`, `21-one-home-per-core-rule.sh`, `22-size-budgets.sh`, `27-skill-evals.sh`
- Raw sources: `docs/raw_sources/contributing/skill-skeletons.md`, `docs/raw_sources/audit-2026-11-30-skills-stress-test.md`
