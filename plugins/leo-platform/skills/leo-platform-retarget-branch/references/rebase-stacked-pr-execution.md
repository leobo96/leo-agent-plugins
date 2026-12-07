# Rebase stacked PR execution

Command mechanics behind the `leo-platform-retarget-branch` policy. `SKILL.md` carries the safety rules and failure prevention; this file carries the exact shell invocations. All commands are available via `python3 scripts/rebase-stacked-pr.py`.

## Check before touching anything

```
python3 scripts/rebase-stacked-pr.py list-stacked --base <base> --base <integration> --base <release>
```

Prints `PR #<n> <head> <- <base> (ahead=N, behind=N)` for every open PR whose base is not a base/integration/release branch — these are stacked PRs. Note which branch is whose base.

## Step 1 — Rebase the LOWEST branch first

The one based on the base or integration branch from the Orchestrator section.

## Step 2 — Rebase every branch stacked on it

```
python3 scripts/rebase-stacked-pr.py rebase <worktree> <base-branch> <old-base-sha> <upper-branch>
```

`<old-base-sha>` is the base branch's tip *before* the rebase — read it from the upper branch's own log, it is the commit its first own commit sits on.

Then force-push the upper branch too. Skipping step 2 strands the work.

## Recovery when the upper PR is already MERGED-but-empty

1. **Do not delete any worktree or local branch.** The commits exist only there.
   `git log --oneline <upper-branch>` confirms it.
2. Rebase as in step 2 above — the commits replay cleanly if the conflict was in the lower branch.
3. Verify the work is actually present, not just that the rebase exited 0:

```
python3 scripts/rebase-stacked-pr.py verify-present <branch> <a-path-the-work-created>
```

Prints `PRESENT` or `MISSING`. Empty output = the commits are not there. This is the check that catches a silent loss; a green `git rebase` says nothing about it.

4. Force-push. If the remote branch was deleted when GitHub closed the PR, `--force-with-lease` fails with `stale info` — confirm with:

```
python3 scripts/rebase-stacked-pr.py check-remote <branch>
```

Prints `EXISTS` or `GONE`. If `GONE`, then a plain `git push` (no force).

5. Open a **replacement** PR. The old one is unrecoverable. Say in the body that it replaces #N and why, so the closed-as-merged PR doesn't read as shipped.

## Rebase mechanics

- Rebase in a **dedicated worktree**, never the primary tree and never the worktree holding a different branch.
- A fresh worktree needs the repo's install before any verification or hook-run push: `leo-platform-git-flow-release` § Git safety.
- Resolve conflicts by checking who **consumes** the disputed symbol on the new base, not by preferring a side:

```
python3 scripts/rebase-stacked-pr.py symbol-consumers <worktree> <symbol>
```

Prints matching lines (excluding the module itself if `--exclude-module` is given).

A symbol your branch deleted may have gained a consumer on the base while you worked. Keep it; delete only what your change genuinely replaced.

- Verify before force-pushing — a hand-resolved conflict is unproven code: the repo's `Typecheck command` run in the worktree (uncached, scope per `Typecheck policy`), then the suite.
- Force-push rule: `leo-platform-git-flow-release` § Git safety.

## After the merge

`gh pr merge --squash --delete-branch` often fails the LOCAL branch delete (`cannot delete branch … used by worktree`) while the merge itself succeeded.

Verify with:

```
python3 scripts/rebase-stacked-pr.py pr-state <n>
```

Prints `STATE=<state> MERGE_COMMIT=<sha>`. Do not re-merge.

The remote branch may also survive that failure; check:

```
python3 scripts/rebase-stacked-pr.py check-remote <branch>
```

and `git push origin --delete` it.

## Also covers

- **Retarget a branch and its PR:** When a feature branch and its open PR must move to another base: read `references/leo-platform-retarget-branch.md`.
