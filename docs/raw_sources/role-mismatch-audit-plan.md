> **Superseded (historical):** written before the 13-plugin layout (`leo-registry`, `leo-shared`, `leo-ctpo` and others). Plugin names below may be old; see ARCHITECTURE.md and `plugins/leo-registry/skills/leo-registry/references/modules.md` for the current state.

# Global Role-Mismatch Audit Plan

## Goal
Audit every skill, command, and agent for role mismatches — where a skill's name prefix, content, or references place it in the wrong role plugin. Fix each mismatch by moving/renaming or splitting (as we did with `leo-ui-copy-storybook` → designer + coder skills).

## Role definitions (from plugin-reorganization-plan.md)

| Plugin | Real-world role |
|---|---|
| leo-product | Product team (pm, design, eng, reviewers) |
| leo-qa | Independent QA |
| leo-platform | Platform / DevOps (release manager) |
| leo-dev-ex | DevEx (agent capabilities, codebase health) |
| leo-prod-ops | Product Ops / SRE |
| leo-ctpo | Tech Lead / EM (org-wide orchestrator) |
| leo-soft-skills | Soft skills (outside role hierarchy) |
| leo-constitution | Cross-cutting infrastructure |

## Audit categories

### 1. Name-prefix vs plugin mismatch
Every skill named `leo-[role]-*` should live in the plugin matching `[role]`. Exceptions: soft skills (`leo-manager-*`) and `leo-soft-skills-*` live in `leo-soft-skills`.

### 2. Content-based role mismatch
A skill's description and body should concern its plugin's role. E.g., an i18n/glossary skill belongs with design (copy voice/tone), not eng; Storybook mechanics belong with eng, not design. Shell safety rules are cross-cutting (soft skills), not dev-ex.

### 3. Agent → skill reference mismatch
An agent should primarily reference skills from its own role (plus soft skills). A PM agent referencing platform git-flow skills, or a QA agent referencing eng routing rules, suggests a misplaced skill.

### 4. Command → skill alias mismatch
Alias commands under `plugins/leo-admin-commands/commands/` are thin wrappers for skills. Check each wraps the right skill (e.g., `leo-backport` command wraps `leo-platform-backport` skill).

## Execution steps

### Step A: Automated name-prefix scan
Script: for each skill folder, extract `leo-[role]-*` prefix from folder name and frontmatter `name:`; compare to containing plugin. Report mismatches.

### Step B: Content review (manual)
Read each skill's SKILL.md description and body. Flag skills whose content concerns a different role than their plugin.

### Step C: Cross-reference scan
For each skill, list all `leo-*` skill names it references. Flag references to skills outside its own role (excluding `leo-soft-skills-*` which are universally allowed).

### Step D: Report and fix
Produce a mismatch report with proposed fixes (move, rename, split, or leave-as-is with justification). Apply fixes through the rename dictionary (`scripts/leo-renames.tsv`) + `leo-apply-renames.py`.

## Verification
Run `bash tests/run.sh` — only pre-existing failures allowed. No new failures.
