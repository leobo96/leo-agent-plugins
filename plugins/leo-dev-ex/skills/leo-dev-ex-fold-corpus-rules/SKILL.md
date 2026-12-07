---
name: leo-dev-ex-fold-corpus-rules
description: Use when folding a corpus of rules from any source (prereq inventory, skill references, agent docs, hook scripts) into their owning skill's references/ as generic, vocabulary-based rule docs. Command implements the platform skill pattern: it reads each source file, extracts the rule, writes references/<id>.md into the owning skill, and links the source file to point at the skill reference.
model: inherit
tools: Read, Grep, Glob, Write, Patch, Bash, Agent, AskUserQuestion, Skill, TodoWrite, ToolSearch, Artifact, ArtifactData, ArtifactComments
---

# Fold corpus rules into skill references

This command folds rules from any corpus into their owning skill's `references/` as generic rule docs, using the **vocabulary technique** (concepts, not products — see `leo-soft-skills-repo-concepts`). It follows the **policy/exec refactor** pattern: `SKILL.md` carries policy, `references/` carries the exec steps.

## What it does

For each source file in the corpus:

1. **Reads** the source file (rule, why, detection, kind, mode, template, adapt, where to place, how to implement, usage, verify).
2. **Maps** it to its owning skill (from the corpus manifest's `skills` array — first skill listed is the owner).
3. **Writes** `plugins/<owner-plugin>/skills/<owner-skill>/references/<id>.md` as a generic rule doc: no product names, only concepts (`Error monitoring`, `Database`, `IaC tool`, `E2E test runner`).
4. **Replaces** the source file with a one-line pointer: "Rule folded into `<owner-skill>/references/<id>.md`."
5. **Updates** `scripts/leo-enforcement-map.py` if needed (GRIT/HOOKS mapping already points at skills, not core).

## Supported corpora

| Corpus folder | Manifest file | Source pattern | Owner field |
|---|---|---|---|
| `scripts/setup/prereqs/inventory/` (folded — all ids now in owning skill `references/`) | `scripts/setup/prereqs/manifest.json` | → `references/<id>.md` | `skills[0]` |
| `plugins/*/skills/*/references/*.md` | skill's own `SKILL.md` | `references/<name>.md` | skill name |
| `plugins/*/agents/*.md` | agent's own frontmatter | `agents/<name>.md` | agent name |
| `plugins/leo-constitution/hooks/*.sh` | `plugins/leo-constitution/hooks/hooks.json` | `hooks/*.sh` | hook's mapped skill |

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
| React | `UI framework` |
| Next.js | `Web framework` |

Do not mention Plannix or any repo-specific product.

## Platform skill pattern

This command itself is a **platform skill**: it produces rule docs rather than executing the rules directly. The platform engineer (`leo-platform-engineer`) can impersonate or spawn it to regenerate all rule docs from any corpus at any time.
