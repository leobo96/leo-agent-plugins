---
name: leo-command-to-skill-alias
description: Use when converting a command into a skill with alias.
version: 0.1.0
author: {name: Leo}
license: MIT
metadata:
  hermes:
    tags: [rename, command, skill, alias]
    related_skills: [leo-plugin-rename]
---

# Move command to skill with alias command

## When to use

A command related to product or factory workflow should live as a skill in its role's plugin, with a thin alias command in `leo-shared-commands/commands/` so user-invoked slash names keep working.

## Prerequisites

- Target plugin exists (e.g. `leo-product-build`, `leo-product-maintain`, `leo-product-ideate`, `leo-factory-improve`, `leo-factory-watch`, `leo-factory-self`, `leo-factory-infra`)
- The command folder exists under `plugins/leo-shared-commands/commands/<name>/`
- `archive/leo-renames.tsv` is writable

## Steps

### 1. Move the command folder to skills

```bash
git mv plugins/leo-shared-commands/commands/<name> plugins/<target-plugin>/skills/<name>
```

Move all contents: `SKILL.md`, `references/`, `scripts/`.

### 2. Remove `disable-model-invocation` from the skill

In `plugins/<target-plugin>/skills/<name>/SKILL.md`, delete the line:

```
disable-model-invocation: true
```

Skills do not set this flag; only user-invoked commands do.

### 3. Create the alias command

Create `plugins/leo-shared-commands/commands/<name>/SKILL.md`:

```yaml
---
name: <name>
description: Use when <purpose> — alias for the `<name>` skill; see that skill for full rules, steps and output.
argument-hint: <hint>
disable-model-invocation: true
---

# <title> (alias)

This command is an alias for the `<name>` skill. All rules, guard rails, steps and output are defined there:

- `plugins/<target-plugin>/skills/<name>/SKILL.md` — policy, guard rails, steps, output
- `plugins/<target-plugin>/skills/<name>/references/` — execution mechanics

Invoke the `<name>` skill directly rather than this alias when possible.
```

### 4. Update `plugin-reorganization-plan.md`

Update the skill→plugin mapping table row for `<name>` to point to its new plugin and role/step:

| `<name>` | `<target-plugin>` | `<Role> · <Step>` |

### 5. Update cross-references

Update any docs, agent files, or other SKILL.md files that reference the command by its old command-path location. Skill names don't change, so name references stay valid — only folder paths and descriptions need review.

### 6. Verify idempotency

```bash
python3 archive/leo-apply-renames.py plugins tests README.md CHANGELOG.md docs/raw_sources/layout.md docs/raw_sources/skills.md docs/raw_sources/repo-values.md docs/raw_sources/settings.md docs/raw_sources/companions.md docs/raw_sources/contributing docs/raw_sources/enforcement.md --dry-run
```

Must print `0 change(s) (dry run)`.

### 7. Run verification tests

```bash
source tests/lib.sh
source tests/cases/01-skills-frontmatter-leo-and-leo-plannix.sh   # SKILL.md name matches folder
source tests/cases/03-rename-dictionary-is-fully-applied.sh       # rename dict idempotent
source tests/cases/07-marketplace-manifest.sh                      # marketplace in sync
source tests/cases/23-references-resolve.sh                        # all references resolve
```

All must pass.

### 8. Commit

Commit all changes together.

## Examples (already done)

| Command | Skill plugin | Alias command |
|---|---|---|
| `leo-ship` | `leo-product-build` | `leo-ship` |
| `leo-hotfix` | `leo-product-maintain` | `leo-hotfix` |
| `leo-backport` | `leo-product-build` | `leo-backport` |
| `leo-retarget-branch` | `leo-product-build` | `leo-retarget-branch` |
| `leo-promote` | `leo-product-build` | `leo-promote` |
| `leo-create-tracker-issue` | `leo-product-ideate` | `leo-create-tracker-issue` |
| `leo-scaffold-backend-module` | `leo-product-build` | `leo-scaffold-backend-module` |
| `leo-extract-components` | `leo-product-build` | `leo-extract-components` |
| `leo-triage-dependabot` | `leo-product-maintain` | `leo-triage-dependabot` |
| `leo-triage-sentry-prod` | `leo-product-maintain` | `leo-triage-sentry-prod` |
| `leo-triage-sentry-nonprod` | `leo-product-maintain` | `leo-triage-sentry-nonprod` |
| `leo-command-to-skill-alias` | `leo-factory-improve` | `leo-command-to-skill-alias` |

## Commands that stay as commands (no skill)

`leo-check-learnings`, `leo-curate-wiki`, `leo-dev-servers`, `leo-find-enforcement-opportunities`, `leo-fold-corpus-rules`, `leo-handoff`, `leo-install-prerequisites`, `leo-whats-next`, `leo-write-team-messages` — these are user-invoked-only and have no corresponding skill, so they remain commands without aliases.
