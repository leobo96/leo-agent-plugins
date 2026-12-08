# Setup, settings and prerequisites

**TL;DR:** one tool, `scripts/setup/leo-setup.py`, prepares a repo for the plugins: fills the vocabulary, installs prerequisite utilities, installs and enables the plugins, reports the feature map and checks the hook wiring; a separate installer applies personal settings.

## What it does

A new repo needs a few things before the agents work well in it: the repo's facts, the small shared utilities the rules assume (a money type, a logger port, test providers), the plugins themselves and a working hook setup. Setup does all of it in one run, refuses to write while a vocabulary key is empty, and is safe to re-run.

## How it is built

| Job | Writes |
|---|---|
| Vocabulary: every concept gets a value or `n/a - <reason>` | hot keys in the instructions file, the rest in `.claude/repo-values.json` |
| Prerequisites: copy utilities, guard tests, test doubles and configs from templates | the repo, plus `.claude/prereqs.json` for path and ignore choices |
| Plugins: install every `leo-agent-plugins` plugin and enable it | user scope, plus `enabledPlugins` in `.claude/settings.local.json` |
| Feature map: report present, missing or `n/a` | nothing; an agent builds it with `leo-soft-skills-feature-map` |
| Hook check: plugin installed and enabled, no duplicate hook entries | nothing |

- **Two modes.** A TUI for people (`python3 scripts/setup/leo-setup.py`) and `scan` / `apply` with flags for agents. `scan` writes nothing.
- **Settings installer.** Plugins cannot ship permissions, model or theme, so `leo-install-settings.py` (or `apply --global-settings`) merges a template into `~/.claude/settings.json`: it sets `leo-ctpo` as the default agent, backs the file up and writes atomically. Delete old backups; they can contain secrets.
- **Prerequisite gate.** At session start the plugin reports what the repo lacks; when an edit relies on a missing utility, a post-edit hook tells the agent to create it first.
- **Companion.** The `superpowers` plugin is recommended, not required; without it the stand-ins take over.

## Flows

**New repo:** add the marketplace (`claude plugin marketplace add <path-to-this-repo>`) → run setup → answer each key → approve prerequisite installs → `apply --install-plugin all` → build the feature map with the skill.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `scripts/setup/leo-setup.py`, `scripts/setup/README.md`, `scripts/setup/leo-install-settings.py`
- `scripts/setup/settings/leo-settings.template.json`
- `plugins/leo-guardians/prereqs/` (manifest, templates, `INVENTORY.md`), `plugins/leo-guardians/hooks/leo-prereqs.py`
- `tests/cases/16-settings-installer.sh`, `scripts/setup/tests/`
- Raw sources: `docs/raw_sources/settings.md`, `docs/raw_sources/companions.md`, `docs/raw_sources/repo-values.md`
