---
name: leo-prod-ops-hotfix
description: Use when a fix must reach production without waiting for the next integration-to-base promotion, branching from the base branch, opening a draft PR into it and back-porting. Needs an `Integration branch` key.
---

# Hotfix straight to the base branch

Roles come from the repo's vocabulary (the `repo-vocabulary` dependency): `<base>` is `Base branch`, `<integ>` is `Integration branch`, `<release>` is `Release branch` when set. `$ARGUMENTS` is the issue keys or a short description. Use only when the developer says hotfix, base or prod; otherwise PRs go the normal route.

## 1. Scope the divergence first

see `references/hotfix-execution.md`.

- `<base>` contained in `<integ>`: clean, proceed. `<base>` has its own commits: earlier hotfixes were never back-ported. Do not blind-rebase (`--onto` silently auto-merges them); report the divergence and ask how to proceed.
- Confirm the bug exists on `<base>`: it is older than `<integ>`, so a diagnosis on `<integ>` may not hold. Check the real lines with `git show origin/<base>:<path>`. A fix already there is dropped from scope.

## 2. Steps in references
Read the reference for the step you are on before you run it.
- Steps 2 and 3, worktree per PR from `<base>`, implement and verify on that base: `references/worktree-and-implement.md`
- Step 4, rebase an existing `<integ>`-based branch onto `<base>`: `references/rebase-existing-branch.md`
- Steps 5 and 6, push, open the draft PR, back-port after merge: `references/push-and-backport.md`

## 3. Consent boundaries
- Pushing the hotfix branch needs no confirmation; invoking this skill is that consent. Opening the draft PR into `<base>` asks once via ask-user (show branch, base and diff stat) unless the user's saved preferences waive it (the `owner-preferences` dependency). Everything else outward-facing stops and reports.
- Force-push (the rebase in step 4) follows the lease rule: `git push --force-with-lease`, only on your own feature branch, never on a shared one; no confirmation on your own feature branch.
- Never `gh pr merge` and never `gh pr ready` without an explicit merge, ship or land instruction in this turn. A merge into the production path is the developer's call.