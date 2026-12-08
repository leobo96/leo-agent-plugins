# Guard hooks (leo-guardians)

**TL;DR:** shell scripts wired to session and tool events block the expensive mistakes (blanket staging, force-push to shared branches, merging on red CI, watch-mode tests) and ask before risky calls, so a rule that must never be broken does not rely on the model remembering it.

## What it does

Most rules live in skills and the agent follows them. A few mistakes are so costly, or so frequent, that the repo enforces them at the moment the agent tries to run a command. A hook sees the command before it runs and allows it, blocks it with a reason, or asks you. Hooks read the repo's vocabulary, so "protected branch" means this repo's base, integration and release branches; in a repo that defines none, they fall back to `main` and `master` or stay inert.

## How it is built

| Event | Script | Decision |
|---|---|---|
| SessionStart | `leo-load-core.sh` | injects the core rules and harness mapping |
| SessionStart | `leo-prereqs.py session` | reports missing prerequisites |
| PreToolUse (Bash) | `leo-guard-git-footguns.sh` | blocks `git add -A` / `.` and `git stash` |
| PreToolUse (Bash) | `leo-guard-force-push.sh` | blocks force-push or delete of long-lived branches and `--no-verify` |
| PreToolUse (Bash) | `leo-merge-ci-gate.sh` | blocks `gh pr merge` while checks are pending or failing |
| PreToolUse (Bash) | `leo-guard-worktree-rm.sh` | requires the background form of a worktree `rm -rf` |
| PreToolUse (Bash) | `leo-guard-prod-curl-pkill.sh` | asks before prod `curl` writes; denies `pkill` and `killall` |
| PreToolUse (Bash) | `leo-guard-test-invocation.sh` | blocks watch-mode test runs that never exit |
| PreToolUse (Bash) | `leo-guard-aws-stripe-destructive.sh` | asks before destructive `aws` verbs and Stripe live writes |
| PreToolUse (Edit/Write) | `leo-guard-lockfiles.sh` | asks before editing a lockfile or a tracked migration |
| PostToolUse (Edit/Write) | `leo-prereqs.py gate` | tells the agent to create a missing prerequisite first |
| PostToolUse (Edit/Write) | `leo-guard-new-suppression.sh` | warns when an edit adds a lint or type suppression |
| PostToolUse (Bash) | `leo-report-push-sha.sh` | after a push, prints the SHA and the right CI lookup |
| Stop | `leo-require-ask-user-question.sh` | a turn that ends on a question must use the ask-user tool |

- **Contract.** Each guard reads one JSON payload on stdin and answers with exit 0 (allow), exit 2 plus a reason (block) or a small JSON decision (ask, deny, context). See [Harness portability](../concepts/harness-portability.md).
- **Shared helpers.** `leo-lib.sh` parses hook input and reads vocabulary values; `n/a` counts as unset.
- **Vendored copies.** When a repo carries a vendored copy of the plugin and the plugin is also installed, the copy steps aside so a hook never fires twice.

## Flows

**A blocked command:** the agent runs `git add -A` → the guard exits 2 with "stage explicit paths" → the agent retries with explicit paths. A denial is a correction, not a reason to ask you.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `plugins/leo-guardians/hooks/hooks.json`: the wiring
- `plugins/leo-guardians/hooks/guards/*.sh` with one `.md` per guard explaining it
- `plugins/leo-guardians/hooks/leo-lib.sh`, `leo-guard-contract.md`
- `tests/cases/11-git-and-workflow-guards.sh`, `12-shared-hook-scripts.sh`
- Raw sources: `docs/raw_sources/layout.md`, `docs/raw_sources/enforcement.md`
