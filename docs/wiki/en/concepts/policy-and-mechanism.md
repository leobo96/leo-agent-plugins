# Policy and mechanism

Every skill keeps its rules in one file and its commands, flags and scripts in others, so a change to the standard and a change to the tooling never share a diff.

## What it does

A skill is a set of instructions an agent loads when a situation matches its description. Over time two kinds of change hit the same file: the rule changed (a new standard), or the command changed (a new flag, a renamed tool). Mixing them made skills long, hard to review and easy to break silently. The repo answers with one rule: **a rule and the command that implements it never live in the same file.**

There are three kinds of skill, and each has a fixed skeleton:

| Kind | Purpose | Shape |
|---|---|---|
| Rules | Conventions that always apply, such as TypeScript or React | Topic, one-line scope, then rule, why and how to check |
| Procedure | Doing something in order, such as shipping or fixing CI | Preconditions, guard rails, numbered steps, report format |
| Audit | A read-only report, such as a convention or test-suite audit | Scope, numbered checks with evidence, report format; never edits |

## How it is built

```mermaid
flowchart TD
  skill["SKILL.md: rules, consent, output contract"]
  skill -->|points to| refs["references/: commands in order"]
  skill -->|points to| scripts["scripts/: testable code"]
  scripts --> evals["eval/: syntax and behavior checks"]
```

The split exists so that a policy edit cannot break tooling, and a tooling edit cannot quietly change what the agent may do. It also shrinks the part that is always loaded: the CI failure fixer went from 9.6 KB to 5.5 KB when its commands moved out. And a script fails loudly with an exit code, where a command pasted into prose fails silently.

The rule of thumb is simple. If you can write it as a rule, it goes in `SKILL.md`. If it is a command, flag, query or id, it goes in `references/` or `scripts/`. Scripts live in the skill's own `scripts/` folder rather than a shared `bin/`, so their paths are relative to the skill and work the same in every harness.

A few constraints keep skills honest. When two files seem to need the same rule, one of them should be a pointer, and a test checks this for the core rules. The frontmatter is strict: `name` matches the folder, and `description` starts with "Use when" and is never quoted, so a colon in it gets reworded. A `SKILL.md` stays near 100 lines and under 9.5 KB, a limit a test checks; long or conditional material moves to `references/`, one level deep. The same principle holds between plugins: a skill never names another plugin's skill, it uses plain words, and each plugin lists what it needs in a generated dependencies skill.

## Flows

### Adding a skill
1. Pick the kind and copy its skeleton from `docs/raw_sources/contributing/skill-skeletons.md`.
2. Write `SKILL.md` and move commands to `references/` or `scripts/`.
3. List the skill in `docs/raw_sources/skills.md`, and add an `eval/` script and trigger cases under `evals/`.
4. Run `bash tests/run.sh`.

### Refactoring an old skill
The leo-dev-ex-skill-policy-exec-refactor skill moves mechanics out of a skill without changing its rules.

### What a stress test found
The audit of 30 November 2026 read the core skills and found rules stated twice and disagreeing: comment rules, abstraction thresholds and the plan-before-code wording. Those conflicts are why "one home per rule" became a test.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `ARCHITECTURE.md`, decisions 1 and 2: the reasoning in full
- `plugins/leo-qa/skills/leo-qa-ci-failure-fixer/`: the reference example, with one policy file, three references and one script
- `tests/cases/21-one-home-per-core-rule.sh` and `tests/cases/22-size-budgets.sh`: the checks named above
- `docs/raw_sources/contributing/skill-skeletons.md` and `docs/raw_sources/audit-2026-11-30-skills-stress-test.md`: the raw sources
