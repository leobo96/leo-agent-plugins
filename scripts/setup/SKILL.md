---
name: leo-setup
description: Use when setting up the leo-constitution plugin in a target repo — configure Orchestrator keys in CLAUDE.md and install missing prerequisites from templates. Interactive TUI; not a recurring command.
---

# Leo Plugin Setup

One-time setup for the leo-constitution plugin in a target repo:

1. **Configure Orchestrator keys** in `CLAUDE.md` (`## Orchestrator` section): base branch, tracker, package manager, typecheck command, etc.
2. **Install missing prerequisites** from `scripts/setup/prereqs/templates/<id>/` into the target repo.

Run the TUI:

```bash
python3 scripts/setup/leo-setup.py
```

It walks through detection → key configuration → prerequisite selection → apply. Re-running is a no-op when everything is already configured and installed.
