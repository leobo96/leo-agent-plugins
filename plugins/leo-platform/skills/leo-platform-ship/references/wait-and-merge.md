# 5. Wait for checks, then merge

First get the `leo-platform-merge-gate` verdict for this PR. Only `AUTO-MERGE` continues; report a `STOP` or `HUMAN-REVIEW` line as the run's result and end the run.

```
python3 scripts/wait-and-merge.py wait-and-check <n>
```

Blocks until every check reaches a terminal state (gh pr checks --watch equivalent). Freshly-triggered checks need a moment to register — an immediate `skipping` is a not-started state, not a real skip.

Then re-fetch for the PR's current head SHA before deciding — never trust a cached or earlier run:

```
HEAD_SHA=<sha>
```

The script prints `HEAD_SHA=<sha>` from `gh pr view <n> --json headRefOid`. Then lists CI runs:

```
RUN <name>: <conclusion>
```

for every run on that commit.

- **All required checks pass** → merge:

```
python3 scripts/wait-and-merge.py merge <n> --sha <HEAD_SHA>
```

Runs `gh pr merge <n> --squash --delete-branch --match-head-commit <HEAD_SHA>`, so a push after the checks were read refuses the merge. A run that is pending or ended in anything but success, skipped or neutral (failure, action_required, startup_failure, stale) fails `wait-and-check`. Checks line: `✅ checks 12/12`.

- **A check fails or stays red** → STOP, do not merge. Report `❌ checks N/M (<failing check>) → not merged, fix or confirm override` and end the run — steps 6-7 do not execute.

- **The developer explicitly said to merge despite red checks this turn** → that overrides the stop; merge and keep the checks line `❌` so the override is on the record. Invoking this skill alone is NOT that override.

Then confirm the merge landed:

```
python3 scripts/wait-and-merge.py state <n>
```

Prints `STATE=<state> MERGED_AT=<sha> MERGE_COMMIT=<sha>`. Verify `STATE=MERGED`.

`--delete-branch` often reports a **local** sync failure (`cannot delete branch … used by worktree`, or `'<base>' is already used by worktree at …` when another worktree has the base checked out) while the merge itself succeeded — treat that as noise, verify `STATE=MERGED`, don't re-merge. It aborts the rest of `--delete-branch`, so step 6 still has to delete BOTH the local and the remote branch by hand; don't read the flag as having done it.
