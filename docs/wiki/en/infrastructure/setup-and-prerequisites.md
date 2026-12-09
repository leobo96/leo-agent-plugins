# Setup, settings and prerequisites

One setup tool prepares a repo for the plugins. It fills in the vocabulary, installs the shared utilities the rules assume, installs and enables the plugins, reports on the feature map, and checks the hook wiring.

## What it does

A new repo needs a few things before the agents work well in it: the repo's facts, the small shared utilities the rules assume (a money type, a logger port, test providers), the plugins themselves and a working hook setup. Setup does all of it in one run. It refuses to write while a vocabulary key is empty, and it is safe to run again.

## How it is built

Setup runs five jobs:

| Job | What it writes |
|---|---|
| Vocabulary | Hot keys in the instructions file, the rest in `.claude/repo-values.json` |
| Prerequisites | Utilities, guard tests, test doubles and configs from templates, plus `.claude/prereqs.json` |
| Plugins | A user-scope install of every plugin, enabled in `.claude/settings.local.json` |
| Feature map | Nothing; it reports whether the map exists, and an agent builds it |
| Hook check | Nothing; it confirms every guard is registered and none is wired twice |

People run `python3 scripts/setup/leo-setup.py` and get an interactive screen. Agents use its `scan` and `apply` subcommands with flags; `scan` writes nothing.

Plugins cannot ship permissions, a default model or a theme, so a separate settings installer merges a template into the user's `~/.claude/settings.json`. It makes the tech lead the default agent, backs the file up first and writes atomically. With `--hooks` it also registers the guard hooks, which is how they get wired. Delete old backups, because they can contain secrets.

At session start the plugin reports what the repo lacks. When an edit relies on a missing utility, a post-edit hook tells the agent to create it first. The superpowers plugin is recommended but not required; without it, the stand-ins take over.

## Flows

### A new repo
1. Add the marketplace with `claude plugin marketplace add <path-to-this-repo>`.
2. Run setup, answer each key and approve the prerequisite installs.
3. Run `apply --install-plugin all`.
4. Build the feature map with the feature map skill.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `scripts/setup/leo-setup.py` and `scripts/setup/README.md`: setup and its guide
- `scripts/setup/leo-install-settings.py` and `scripts/setup/settings/leo-settings.template.json`: the settings installer
- `scripts/setup/prereqs/` and `scripts/setup/leo-prereqs.py`: prerequisite templates and the gate
- `tests/cases/16-settings-installer.sh` and `scripts/setup/tests/`: the checks
