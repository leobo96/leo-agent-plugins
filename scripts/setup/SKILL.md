---
name: leo-setup
description: Use when setting up Leo plugin tooling in a target repo — configure Orchestrator keys in CLAUDE.md and install missing prerequisites from templates. A TUI for people, and scan and apply subcommands (JSON) for agents; not a recurring command.
---

# Leo Plugin Setup

One-time setup for Leo plugin tooling in a target repo:

1. **Configure Orchestrator keys** in `CLAUDE.md` (`## Orchestrator` section): base branch, tracker, package manager, typecheck command, etc.
2. **Install missing prerequisites** from `scripts/setup/prereqs/templates/<id>/` into the target repo.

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
2. Decide values from the repo itself (files, scripts, workflows); leave a key unset when unsure and say so, never invent a value.
3. `apply --dry-run` with the chosen flags returns `claudeMdDiff` and what would be installed; review it, then run the same command without `--dry-run`.
4. `apply` only changes keys you `--set`, appends new keys after the last key line, and leaves every other line of `CLAUDE.md` as written. `--path` and `--ignore` write `.claude/prereqs.json`; `--install` copies the template files and skips existing ones.
