---
name: leo-fold-prereq-rules
description: Use when folding the prerequisite inventory rules from plugins/leo-core/prereqs/inventory/ into their owning skill's references/ as generic, vocabulary-based rule docs. Command implements the factory skill pattern: it reads each inventory/<id>.md, extracts the rule, writes references/<id>.md into the owning skill, and links the inventory file to point at the skill reference.
model: inherit
tools: Read, Grep, Glob, Write, Patch, Bash, Agent, AskUserQuestion, Skill, TodoWrite, ToolSearch, Artifact, ArtifactData, ArtifactComments
---

# Fold prerequisite rules into skill references

This command folds each rule from `plugins/leo-core/prereqs/inventory/<id>.md` into the owning skill's `references/<id>.md`, using the **vocabulary technique** (concepts, not products — see `leo-repo-concepts`). It follows the **policy/exec refactor** pattern: `SKILL.md` carries policy, `references/` carries the exec steps.

## What it does

For each `prereqs/inventory/<id>.md`:

1. **Reads** the inventory file (rule, why, detection, kind, mode, template, adapt, where to place, how to implement, usage, verify).
2. **Maps** it to its owning skill (from `manifest.json`'s `skills` array — first skill listed is the owner).
3. **Writes** `plugins/<owner-plugin>/skills/<owner-skill>/references/<id>.md` as a generic rule doc: no product names (Sentry, DynamoDB, SST, Playwright, etc.), only concepts (`Error monitoring`, `Database`, `IaC tool`, `E2E test runner`).
4. **Replaces** `prereqs/inventory/<id>.md` with a one-line pointer: "Rule folded into `<owner-skill>/references/<id>.md`."
5. **Updates** `scripts/leo-enforcement-map.py` if needed (GRIT/HOOKS mapping already points at skills, not core).

## Vocabulary technique applied

Each folded reference uses **concept keys**, not product names:

| Instead of | Use |
|---|---|
| Sentry | `Error monitoring` |
| DynamoDB | `Database` |
| SST/CDK/serverless | `IaC tool` |
| Playwright | `E2E test runner` |
| vitest | `Test runner` |
| Bruno/Hurl/Postman | `API client` |
| zod | `Schema library` |
| Biome | `Linter` |

## Factory skill pattern

This command itself is a **factory skill**: it produces rule docs rather than executing the rules directly. The factory engineer (`leo-factory-engineer`) can impersonate or spawn it to regenerate all rule docs from the inventory at any time.
