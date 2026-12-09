# Back-port execution

Command mechanics behind the `leo-platform-backport` policy. `SKILL.md` carries the guard rails and roles; this file carries the exact shell invocations.

## Step 1 — Location and clean tree
```bash
git rev-parse --abbrev-ref HEAD
git status --porcelain
```
The merge always runs in a temporary worktree (step 3), so a dirty tree or `<integ>` checked out elsewhere never blocks it. Name the dirty files in the report and never touch them.

## Step 2 — Divergence
```bash
git fetch origin
git rev-list --count origin/<integ>..origin/<base>
git rev-list --count origin/<base>..origin/<integ>
git log --oneline --no-decorate origin/<integ>..origin/<base>
```
When `<base>` is 0 ahead, stop: nothing to back-port. Never substitute the `Release branch` for `<base>`, and never merge it into `<integ>`: with the base in between, `<integ>` receives the base only.

## Step 3 — Sync `<integ>` in a temporary detached worktree
```bash
git worktree add --detach <Worktrees folder>/backport origin/<integ>
```
Never by checking it out in the primary checkout. On failure stop and report instead of reconciling. With `Typecheck policy` `pre-push hook`, install dependencies there with the repo's `Install command` before the push (a bare worktree fails the hook); never `--no-verify`.

## Step 4 — Merge
```bash
git merge --no-ff --no-squash origin/<base> -m "Merge <base> into <integ> (back-port)"
```
On conflict, stop, list the conflicted files and hand back.

## Step 5 — Push and verify
```bash
git push origin HEAD:<integ>
```
from that worktree, then remove it; confirm with:
```bash
git log --oneline -3 origin/<integ>
```

## Report
Report the final `origin/<integ>` tip and the number of commits brought over.

## Consent boundaries
Use a real merge commit, never a squash. Run every step from the primary repo with absolute paths. Stop and report if any step fails; never force-push; never stash.
