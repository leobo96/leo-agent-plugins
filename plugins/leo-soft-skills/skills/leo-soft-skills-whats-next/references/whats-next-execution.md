# What is next — execution

Command mechanics behind the `leo-soft-skills-whats-next` policy. `SKILL.md` carries the report-only rules and output format; this file carries the exact shell invocations.

## Open PRs

```bash
gh pr view <pr>
gh pr list --author @me --json number,title,state,isDraft,mergeStateStatus
```

## Runs

```bash
gh run list --branch <base> --limit 5 --json status,conclusion,workflowName,headBranch
```

Repeat `gh run list --branch <branch> --limit 5` for each branch in play.

## Worktrees and branches

```bash
git worktree list --porcelain
git status --porcelain
git branch --list --format='%(refname:short)'
```

Run per worktree by changing directory with `git -C <worktree>` or the package manager's directory flag, never by relying on shell cwd.
