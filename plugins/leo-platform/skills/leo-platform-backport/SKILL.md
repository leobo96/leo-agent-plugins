---
name: leo-platform-backport
description: Use when the base branch must be merged back into the integration branch after a squash, a hotfix or a release (a real merge commit, in a temporary worktree). Needs an `Integration branch` key.
---

# Back-port the base branch
Roles come from the repo's vocabulary (the `repo-vocabulary` dependency): `<base>` is `Base branch`, `<integ>` is `Integration branch`. No `Integration branch` set: say there is nothing to back-port and stop.

Use a real merge commit, never a squash. Before the merge commit is created, state `<base>` tip, `<integ>` tip and the commits to bring over, and ask once via ask-user; the user's saved preferences may waive it (the `owner-preferences` dependency). When `leo-platform-ship` or the hotfix skill already got a yes covering the back-port in this turn, do not ask again.

**A conflict is resolved when it safely can be** (`references/backport-execution.md`, Step 4): both sides kept, nothing dropped, verified, resolution shown in the report. A conflict that is not safe stops and hands back, naming the files and the reason.

**The source is always the `Base branch` (staging), never the `Release branch` (master).** When the base sits between the release and the integration branch, master is never merged into the integration branch: a promotion reaches `<integ>` through the base, so the base's merge into `<integ>` already carries it. If asked to back-port the release branch, stop and say so. see `references/backport-execution.md`.

## Steps

see `references/backport-execution.md`.

## Report

Report the final `origin/<integ>` tip and the number of commits brought over.