# Merge steps (after an AUTO-MERGE verdict)

Absolute paths everywhere (`git -C <repo root>`). Never read an exit code through a pipe or a trailing `echo`.

## 1. Resolve the PR and how far behind it is
```bash
gh pr view <n> --json number,title,state,isDraft,baseRefName,headRefName,headRefOid,mergeable,mergeStateStatus,commits
git -C <repo root> rev-list --count HEAD..origin/<baseRefName>
```
- A sub-PR into an umbrella branch: record `headRefOid` as `MERGED_TIP` and fetch the branch now; cleanup uses it after the branch is gone.
- More than about 10 commits behind: fetch, rebase in the branch's own worktree (never the primary tree) onto `origin/<baseRefName>`, re-fetch right before the push and use `--force-with-lease`. A rebase conflict stops the run: `rebase conflict (<files>) -> resolve manually`.

## 2. Wait for checks
```bash
gh pr checks <n> --watch
gh pr checks <n>
HEAD_SHA="$(gh pr view <n> --json headRefOid --jq .headRefOid)"
gh run list --branch <headRefName> --workflow "<PR workflow>" --json databaseId,headSha,status,conclusion
```
- A completed run with `headSha` equal to `HEAD_SHA`, `conclusion` success and every required check passing: merge.
- No run on `HEAD_SHA`: `gh pr checks` can show nothing red and prove nothing. Put the PR back to draft and ready again, then wait.
- A check fails or stays red: do not merge. `checks 11/12 (<failing check>) -> not merged`.
- A PR into an umbrella branch does not wait for CI.

## 3. Merge
```bash
gh pr merge <n> --squash --delete-branch
```
A feature or hotfix PR is squashed. A long-lived pair (integration to base) is a real merge (`--merge`). A release PR is never merged here. A sub-PR into an umbrella lands by local squash and close, never through `gh pr merge`.

## 4. Prove it landed
```bash
gh pr view <n> --json state,mergedAt,mergeCommit
```
`--delete-branch` often reports a local sync failure (the branch used by a worktree) while the merge succeeded. Check that `state` is `MERGED` and do not merge again. Delete the local and the remote branch yourself.

## 5. Hand off
- Base is `Base branch` and an `Integration branch` is set: run the back-port in the same turn (`leo-platform-backport`).
- Link the PR and move the issue in the `Tracker` (never to a `Human-only statuses` value).
- Open the promotion PR as a draft when none is open (`leo-platform-promote`). Never mark it ready or merge it.

## Report lines
`merged #<n> "<title>" -> <base> (<sha>)` and `checks <passed>/<total>`. The merge line and the back-port line are both mandatory when the merge happened; a failed line names its cause on the same line.
