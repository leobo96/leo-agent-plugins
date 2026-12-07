---
name: leo-merge-base-to-integration
description: Use when the base branch must be merged back into the integration branch after a squash, a hotfix or a release (a real merge commit, in a temporary worktree). Needs an `Integration branch` key.
disable-model-invocation: true
---

# Back-port the base branch
Roles come from the repo's `## Orchestrator` section (`leo-repo-concepts`): `<base>` is `Base branch`, `<integ>` is `Integration branch`. No `Integration branch` set: say there is nothing to back-port and stop.

Use a real merge commit, never a squash. see `references/backport-execution.md`.

## Steps

see `references/backport-execution.md`.

## Report

Report the final `origin/<integ>` tip and the number of commits brought over.