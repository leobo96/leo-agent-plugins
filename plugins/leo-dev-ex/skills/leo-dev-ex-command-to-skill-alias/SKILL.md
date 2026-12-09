---
name: leo-dev-ex-command-to-skill-alias
description: Use when converting a user-invoked command into a skill with an alias command.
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

A user-invoked command that needs implementation lives as a skill in its role's plugin, with a thin alias command in `leo-admin-commands/commands/` so existing slash-name invocations keep working.

**Not every skill needs a command alias.** Skills that are only invoked by agents (preloaded or called via the Skill tool) stay as skills with no command wrapper. Only create an alias command when there's an existing user-facing slash name that needs a skill backing it.

## Prerequisites

- Target plugin exists (e.g. `leo-product`, `leo-prodops`, `leo-dev-ex`, `leo-platform`)
- The command folder exists under `plugins/leo-admin-commands/commands/<name>/`
- `scripts/leo-renames.tsv` is writable

## Steps

### 1. Move the command folder to skills

```bash
git mv plugins/leo-admin-commands/commands/<name> plugins/<target-plugin>/skills/<name>
```

Move all contents: `SKILL.md`, `references/`, `scripts/`.

### 2. Remove `disable-model-invocation` from the skill

In `plugins/<target-plugin>/skills/<name>/SKILL.md`, delete the line:

```
disable-model-invocation: true
```

Skills do not set this flag; only user-invoked commands do.

### 3. Create the alias command (only if the name was user-invoked)

If the old command name was invoked by users via slash commands, create `plugins/leo-admin-commands/commands/<name>/SKILL.md`:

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

If the skill is agent-only (preloaded or called via Skill tool), skip this step — no alias command needed.

### 4. Update `plugin-reorganization-plan.md`

Update the skill→plugin mapping table row for `<name>` to point to its new plugin and role/step:

| `<name>` | `<target-plugin>` | `<Role> · <Step>` |

### 5. Update cross-references

Update any docs, agent files, or other SKILL.md files that reference the command by its old command-path location. Skill names don't change, so name references stay valid — only folder paths and descriptions need review.

### 6. Verify idempotency

```bash
python3 scripts/leo-apply-renames.py plugins tests README.md CHANGELOG.md docs/raw_sources/layout.md docs/raw_sources/skills.md docs/raw_sources/repo-values.md docs/raw_sources/settings.md docs/raw_sources/companions.md docs/raw_sources/contributing docs/raw_sources/enforcement.md --dry-run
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
| the `leo-platform` module (ship) | the `leo-platform` module | the `leo-platform` module (ship) |
| the `leo-prodops` module (hotfix) | `leo-prodops` | the `leo-prodops` module (hotfix) |
| the `leo-platform` module (backport) | the `leo-platform` module | the `leo-platform` module (backport) |
| the `leo-platform` module (leo-platform-retarget-branch) | the `leo-platform` module | the `leo-platform` module (leo-platform-retarget-branch) |
| the `leo-platform` module (promote) | the `leo-platform` module | the `leo-platform` module (promote) |
| the `leo-product` module (pm-create-tracker-issue) | `leo-product` | the `leo-product` module (pm-create-tracker-issue) |
| the `leo-product` module (eng-scaffold-backend-module) | `leo-product` | the `leo-product` module (eng-scaffold-backend-module) |
| the `leo-product` module (eng-extract-components) | `leo-product` | the `leo-product` module (eng-extract-components) |
| the `leo-prodops` module (triage-dependabot) | `leo-prodops` | the `leo-prodops` module (triage-dependabot) |
| `leo-triage-sentry-prod` | `leo-prodops` | `leo-triage-sentry-prod` |
| `leo-triage-sentry-nonprod` | `leo-prodops` | `leo-triage-sentry-nonprod` |

Skills that are agent-only (no command alias): the `leo-platform` module (preflight-checks), the `leo-platform` module (pr-hygiene-gate), the `leo-qa` module (test-architecture-rules).

## Commands that stay as commands (no skill)

None today: every command in `plugins/leo-admin-commands/commands/` is an alias. A user-invoked-only command with no corresponding skill would stay a command without an alias and be listed here.
