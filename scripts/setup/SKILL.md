---
name: leo-setup
description: Use when setting up Leo plugin tooling in a target repo — configure Orchestrator keys in AGENTS.md or CLAUDE.md and install missing prerequisites from templates. A TUI for people, and scan and apply subcommands (JSON) for agents; not a recurring command.
---

# Leo Plugin Setup

One-time setup for Leo plugin tooling in a target repo:

1. **Configure the vocabulary keys**: base branch, tracker, package manager, typecheck command, etc. Keys already in `AGENTS.md` or `CLAUDE.md` (`## Orchestrator`) stay there and are updated in place; every new key is written to `.claude/repo-values.json`, so the instructions file does not grow by 100 lines loaded into every session.
2. **Install missing prerequisites** from `scripts/setup/prereqs/templates/<id>/` into the target repo.
3. **Install missing plugins** of the `leo-agent-plugins` marketplace (`claude plugin install <name>@leo-agent-plugins`): the TUI lists them on the Apply screen, agent mode uses `apply --install-plugin <name>` or `--install-plugin all`; Apply also enables each plugin in the repo's gitignored `.claude/settings.local.json` (`enabledPlugins`, other content kept); `scan` reports `pluginsNotEnabledLocally`, `missingPlugins` and `hooks` (`leo-guardians` enabled, no duplicate hook entries in the repo's `settings.json` or `settings.local.json`; the plugin's own `hooks.json` is the one wiring, setup writes no hook entries).

Run the TUI:

```bash
python3 scripts/setup/leo-setup.py
```

It walks through detection → key configuration → prerequisite selection → apply. Re-running is a no-op when everything is already configured and installed.

## Agent mode (no TUI)

An agent drives the same setup with two subcommands, both printing JSON. No arguments still opens the TUI.

```bash
python3 scripts/setup/leo-setup.py scan [--root <repo>]
python3 scripts/setup/leo-setup.py apply [--root <repo>] [--dry-run] \
  [--set "Key=value"]... [--install <id>]... [--ignore <id>]... [--path "<id>=<path>"]...
```

1. `scan` returns the vocabulary (`keys`: name, concept, example, current value, `defined`), the detected package manager, `missingPrereqs` (each with `needsPath` when its path is a placeholder) and `ignoredPrereqs`. Keys come from the concept table plus any key the repo already defines.
2. Decide values from the repo itself (files, scripts, workflows), never invent one. Every key must end up with a value: `apply` refuses to write (exit 1, `error` and `missingKeys` in the JSON) while any vocabulary key is empty, and the TUI will not leave the keys screen. When a concept truly does not apply, or the value needs the user, set `n/a - <reason>` and say so in the report. `scan` returns `complete` and `undefinedKeys`.
3. `apply --dry-run` with the chosen flags returns `claudeMdDiff` and what would be installed; review it, then run the same command without `--dry-run`.
4. `apply` only changes keys you `--set`: a key already in `CLAUDE.md` is updated there in place, every other key goes to `.claude/repo-values.json`, and every other line of `CLAUDE.md` stays as written. `scan` shows each key's `home`. `--path` and `--ignore` write `.claude/prereqs.json`; `--install` copies the template files and skips existing ones.
