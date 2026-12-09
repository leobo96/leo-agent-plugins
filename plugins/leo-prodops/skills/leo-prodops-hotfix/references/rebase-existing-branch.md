## 4. Rebase an existing branch onto the base branch

When the work already sits on top of `<integ>`:
- `git -C <worktree> rebase --onto origin/<base> origin/<integ>`
- `git -C <worktree> log --oneline origin/<base>..HEAD` must list only your commits.
- `git push --force-with-lease origin fix/<slug>`, then `gh pr edit <N> --base <base>`.
- `gh pr view <N> --json baseRefName,commits` to confirm base and commit count.

Re-verify after the rebase (step 3) and grep that your changes survived it. Force-push rule: the lease rule: `git push --force-with-lease`, never on a shared branch; no confirmation on your own feature branch.
