# Hotfix execution

Command mechanics behind the `leo-platform-hotfix` policy. `SKILL.md` carries the consent boundaries and roles; this file carries the exact shell invocations.

## Step 1 — Scope the divergence

```bash
git fetch origin <base> <integ> -q
git merge-base --is-ancestor origin/<base> origin/<integ>
git rev-list --count origin/<base>..origin/<integ>
```

- `<base>` contained in `<integ>`: clean, proceed.
- `<base>` has its own commits: earlier hotfixes were never back-ported. Do not blind-rebase (`--onto` silently auto-merges them); report the divergence and ask how to proceed.

## Check the bug exists on `<base>`

Confirm the bug exists on `<base>`: it is older than `<integ>`, so a diagnosis on `<integ>` may not hold. Check the real lines:

```bash
git show origin/<base>:<path>
```

A fix already there is dropped from scope.

## Remaining steps

- Steps 2 and 3, worktree per PR from `<base>`, implement and verify on that base: `references/worktree-and-implement.md`
- Step 4, rebase an existing `<integ>`-based branch onto `<base>`: `references/rebase-existing-branch.md`
- Steps 5 and 6, push, open the draft PR, back-port after merge: `references/push-and-backport.md`

## Consent boundaries
- Pushing the branch and opening the draft PR need no confirmation; invoking this skill is that consent. Everything else outward-facing stops and reports.
- Force-push (the rebase in step 4) follows the lease rule: `git push --force-with-lease`, never on a shared branch; no confirmation on your own feature branch; no confirmation on your own feature branch.
- Never `gh pr merge` and never `gh pr ready` without an explicit merge, ship or land instruction in this turn. A merge into the production path is the developer's call.
