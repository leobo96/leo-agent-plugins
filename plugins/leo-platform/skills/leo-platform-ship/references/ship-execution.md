# Ship execution

Command mechanics behind the `leo-platform-ship` policy. `SKILL.md` carries the guard rails and workflow; this file carries the exact shell invocations.

## Working tree sweep (step 1)
```bash
git -C <primary repo path> worktree list
git -C <each path> status --porcelain
```
Report every dirty tree with its exact files. Stop only when the PR's own worktree is dirty (it blocks cleanup in step 6). A dirty primary repo does not stop the run: step 7 back-ports from a temporary worktree. Never stash to clear a tree.

## Open PR (step 2-3)
`references/open-pr.md` covers opening a PR when none exists.

## Local gates (step 3)
- **Typecheck command:** run the repo's `Typecheck command` from the repo root (never a per-package variant that would miss cross-package breakage) — with `gates` or `every change`. With `pre-push hook`, skip it (the hook runs it on push).
- **Related-test command:** run it in the foreground with a long timeout.
- **QA sign-off:** for a tier M or L change (tier S is exempt) with the `leo-qa` module (sign-off) installed, check the PR carries its PASS or PASS WITH OPEN ITEMS verdict. No verdict or a BLOCK: stop before the merge and report it. Plugin not installed: say the gate was not available and continue.
- **Security sign-off:** when the diff touches auth or sessions, an id-loaded record, stored or sent personal data, headers or CORS, a vendor integration or webhook, or a dependency, and the `leo-security` module (sign-off) is installed, check the PR carries its PASS or PASS WITH OPEN ITEMS verdict. No verdict or a BLOCK: stop before the merge and report it. Plugin not installed: say the gate was not available and continue.
- Never start a full production build or a long local e2e run to reproduce a CI failure: push and let CI verify.

## Resolve PR state (step 4)
```bash
gh pr view $ARGUMENTS --json number,title,state,isDraft,baseRefName,headRefName,headRefOid,mergeable,mergeStateStatus,commits
```
For an umbrella sub-PR record `headRefOid` as `MERGED_TIP` and fetch its branch now: step 6b cuts the other sub-PRs at that SHA after the branch is gone.

## How far behind base (step 4)
```bash
git -C <primary repo path> rev-list --count HEAD..origin/<baseRefName>
```
Above 10, rebase in the branch's own worktree (never the primary tree) onto `origin/<baseRefName>` and push with `--force-with-lease`, re-fetching immediately before the push.

## Mark draft ready (step 4)
```bash
gh pr ready <n>
```
Report `marked ready`.

## Rebase umbrella sub-PRs (step 6b)
Read `references/umbrella-rebase.md` and run it in full; skipping it leaves stale SHAs that conflict at the next squash.

## Back-port (step 7)
Follow `leo-platform-backport` step by step; it merges all of `origin/<base>` into `<integ>` with a real merge commit and pushes. A dirty primary tree is not a stop (it routes through a temporary worktree).

## Open promotion PR (step 7b)
Read `references/promotion-pr.md` for the exact flow.

## Tracker documentation (step 8)
Read `references/tracker-documentation.md` before touching the tracker; creating or attaching to a project still asks.

## Report format
Read `references/report-format.md` before reporting.
