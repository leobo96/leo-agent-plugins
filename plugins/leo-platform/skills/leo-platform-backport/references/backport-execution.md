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
On conflict, list the conflicted files and decide per file, then verify before the merge commit:

**Resolve it yourself** when every conflict is additive or mechanical and the intent of both sides is clear from `git log -p <merge-base>..origin/<base> -- <file>` and `git log -p <merge-base>..origin/<integ> -- <file>`:
- both sides added entries, rules, fixtures, imports or list items near each other: keep both;
- both sides edited the same rule or line toward the same goal: combine them into one version that has every change of both, never "ours" or "theirs" wholesale;
- generated or derived files (lockfile, snapshots, catalog indexes): regenerate with the repo's command instead of editing by hand.

**Stop and hand back** (abort with `git merge --abort`, remove the worktree, list the files and the reason) when any of these hold:
- the two sides change the same logic in incompatible ways, or a resolution needs a product or behaviour decision;
- the file is in an area owned by someone other than the developer (the `Domains` key), a persisted schema or shape, auth, money or infra, unless that owner already confirmed;
- a conflict marker survives in a file you cannot parse or regenerate, or a check below cannot be run.

**Verify before committing a resolution:** no marker left (`git diff --check`), the files parse, the narrowest check covering them passes (the repo's `Lint command` on the files, plus `Related-test command` when tests or fixtures are among them). A failing check means hand back, not commit.

**Show the resolution:** print `git diff origin/<integ> -- <resolved files>` for each resolved file in the report, with one line per file on what was combined. The merge commit message stays `Merge <base> into <integ> (back-port)`; a resolved conflict adds a body line `Conflicts resolved: <files>`.

## Step 5 — Push and verify
```bash
git push origin HEAD:<integ>
```
from that worktree, then remove it; confirm with:
```bash
git log --oneline -3 origin/<integ>
```

## Report
Report the final `origin/<integ>` tip and the number of commits brought over, plus any conflict you resolved (file, what was combined, the check that passed).

## Consent boundaries
Use a real merge commit, never a squash. Run every step from the primary repo with absolute paths. Stop and report if any step fails; never force-push; never stash.
