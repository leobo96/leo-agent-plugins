# Guard hooks

Shell scripts registered on session and tool events block the expensive mistakes and ask before risky calls, so a rule that must never be broken does not rely on the model remembering it.

## What it does

Most rules live in skills, and the agent follows them. A few mistakes are so costly, or so frequent, that the repo enforces them at the moment the agent tries to run a command. A hook sees the command before it runs and allows it, blocks it with a reason, or asks you. Hooks read the repo's vocabulary, so "protected branch" means this repo's base, integration and release branches. In a repo that defines none, they fall back to `main` and `master` or stay inert.

## How it is built

The guard scripts live in the leo-guardians plugin. The plugin does not wire them itself: the settings installer registers them in your settings from `hooks.settings.json`, resolving each script's path to this checkout. They are grouped here by the moment they run.

### When a session starts
The prerequisites check reports what the repo is missing. No rules are injected at session start: rules live in skills, and the tech lead's agent prompt carries the harness mapping.

### Before a shell command runs
| Guard | Decision |
|---|---|
| Git footguns | Blocks `git add -A`, `git add .` and `git stash` |
| Force push | Blocks force-push or deletion of long-lived branches, and `--no-verify` |
| Merge CI gate | Blocks `gh pr merge` while checks are pending or failing |
| Worktree remove | Requires the background form of a worktree `rm -rf` |
| Prod curl and pkill | Asks before production `curl` writes; denies `pkill` and `killall` |
| Test invocation | Blocks watch-mode test runs that never exit |
| AWS and Stripe | Asks before destructive `aws` verbs and Stripe live writes |

### Around file edits
Before an edit, the lockfile guard asks before changing a lockfile or a tracked migration. After an edit, the prerequisites gate tells the agent to create a missing prerequisite first, and the suppression guard warns when the edit adds a lint or type suppression.

### After a push, and at the end of a turn
After a push, a hook prints the commit and the right CI lookup for it. When a turn ends on a question, the stop hook requires the question to go through the ask-user tool.

Each guard reads one JSON payload on standard input and answers with exit 0 to allow, exit 2 and a reason to block, or a small JSON decision to ask, deny or add context ([Harness portability](../concepts/harness-portability.md)). A shared library parses the input and reads vocabulary values, counting `n/a` as unset. When a repo carries a vendored copy of the plugin and the plugin is also installed, the copy steps aside so a hook never fires twice.

## Flows

### A blocked command
1. The agent runs `git add -A`.
2. The guard exits 2 with "stage explicit paths".
3. The agent retries with explicit paths. A denial is a correction, not a reason to ask you.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-guardians/hooks/hooks.settings.json` and `scripts/setup/leo-install-settings.py`: the wiring and its installer
- `plugins/leo-guardians/hooks/guards/`: one script per guard, each with a `.md` explaining it
- `plugins/leo-guardians/hooks/leo-lib.sh` and `leo-guard-contract.md`: the library and the contract
- `tests/cases/11-git-and-workflow-guards.sh` and `12-shared-hook-scripts.sh`: the checks
