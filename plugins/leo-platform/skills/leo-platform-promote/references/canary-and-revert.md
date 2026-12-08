# Post-deploy canary and revert

Distilled from gstack (MIT) `canary` and `land-and-deploy`; a rewrite, not a copy.

## Canary after a deploy
Capture a baseline before the deploy (per page: console errors, load timing, failed requests, key text, a screenshot). After the deploy re-check each page every ~60 seconds for the chosen duration; every check opens the page fresh. Compare to the baseline:
1. Page load failure: critical.
2. New console errors not in the baseline: high.
3. Load time over 2x baseline: medium.
4. New 404s: low.
- **Alert on changes, not absolutes:** a page with 3 baseline errors is fine at 3; one new error is the alert.
- **Do not cry wolf:** alert only when a pattern persists across 2 or more consecutive checks; a first occurrence is pending. Confirmed critical or high: tell the user at once with time, page, finding, evidence, baseline vs current.
- Report which target and revision were verified and which were not; a skipped canary is "unverified", never "healthy".

## Merge and deploy gates
Check CI on the exact head you will merge; a moved head restarts the checks. Failing required checks, no CI at all, or merge conflicts stop the merge. Wait for CI with one watcher, never your own poll loop. After merge, wait for the deploy by its own signal (workflow run, platform release record, auto-deploy status) and say which strategy you used.

## Revert
Only on the user's explicit rollback choice; explain that it adds inverse commits and production is not restored until the rollback deploys and health is checked. Require a clean worktree and fast-forward to the fetched base tip; a dirty, diverged or occupied base stops with ROLLBACK PENDING, never a reset or force. Inspect the landed commit's parents:
- two parents: `git revert -m 1 <merge>`;
- one parent, confirmed squash: `git revert <sha>`;
- rebase merge: establish the exact landed range and revert it newest-first (the merge-commit id alone is only the last commit);
- unknown method or other shapes: stop and ask for a manual rollback, never guess.
Push the revert to the base; if branch protection rejects it, push a `revert/pr-<n>` branch and open a PR, report ROLLBACK PENDING and never merge it without approval. Only a confirmed rollback deploy plus a healthy canary is REVERTED. Keep the original merge SHA in the report.
