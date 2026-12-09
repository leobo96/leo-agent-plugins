---
name: leo-dev-ex-fold-corpus-rules
description: Use when folding a corpus of rules from any source into their owning skill's references/ as generic, vocabulary-based rule docs; writes references/<id>.md per rule and links each source file to its skill reference.
---

# Fold corpus rules into skill references

This skill folds rules from any corpus into their owning skill's `references/` as generic rule docs, using the **vocabulary technique** (concepts, not products — see the `repo-vocabulary` dependency). It follows the **policy/exec refactor** pattern: `SKILL.md` carries policy, `references/` carries the exec steps.

## What it does

For each source file in the corpus:

1. **Reads** the source file (rule, why, detection, kind, mode, template, adapt, where to place, how to implement, usage, verify).
2. **Maps** it to its owning skill (from the corpus manifest's `skills` array — first skill listed is the owner).
3. **Writes** `plugins/<owner-plugin>/skills/<owner-skill>/references/<id>.md` as a generic rule doc: no product names, only concepts (`Error monitoring`, `Database`, `IaC tool`, `E2E test runner`).
4. **Replaces** the source file with a one-line pointer: "Rule folded into `<owner-skill>/references/<id>.md`."
5. **Updates** `scripts/leo-enforcement-map.py` if needed (GRIT/HOOKS mapping already points at skills, not core).

## Dry-run first, ask before applying

The fold rewrites other skills' `references/` and replaces source files, so it never runs live in one step.
1. **Dry-run:** compute every write and replacement without touching a file; show the list (source, owner skill, target `references/<id>.md`, pointer replacement) and a diff of each target.
2. **Ask:** ask once via ask-user to apply the shown set; on a no or an edit request, stop and revise the plan.
3. **Apply live:** only after a yes, write exactly the shown set. Edit files only: never stage or commit. See `references/execution.md` for the mechanics.

## Supported corpora

| Corpus folder | Manifest file | Source pattern | Owner field |
|---|---|---|---|
| `scripts/setup/prereqs/inventory/` (folded — all ids now in owning skill `references/`) | `scripts/setup/prereqs/manifest.json` | → `references/<id>.md` | `skills[0]` |
| `plugins/*/skills/*/references/*.md` | skill's own `SKILL.md` | `references/<name>.md` | skill name |
| `plugins/*/agents/*.md` | agent's own frontmatter | `agents/<name>.md` | agent name |
| `plugins/leo-guardians/hooks/*.sh` | `plugins/leo-guardians/hooks/hooks.json` | `hooks/*.sh` | hook's mapped skill |

## Vocabulary

Write concept keys, not product names (`Error monitoring`, `Database`, `Linter`, `Test runner`). The key list lives in the `repo-vocabulary` dependency (its concepts reference); add a missing key there, not here. Do not mention Plannix or any repo-specific product.
