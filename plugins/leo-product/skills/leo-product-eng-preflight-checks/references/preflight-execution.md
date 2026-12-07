# Preflight execution

Command mechanics behind the `leo-product-eng-preflight-checks` policy. `SKILL.md` carries the guard rails and checks; this file carries the exact shell invocations.

## 1. Overlap
```bash
gh pr list --base <base> --state all --limit 30 --search "<key or keyword>"
gh pr list --state open --json number,title,headRefName,files
git log origin/<base> --since=30.days -S"<keyword>" --oneline
```
List every hit with its state; a merged or open hit means the work may already exist.

## 2. Base freshness
```bash
git fetch origin <base>
git rev-list --count <base>..origin/<base>
```
A stale local base misleads diffs. Branch work from `origin/<base>`, never the local branch.

## 3. Cloud account
Run the repo's `Cloud account check` and state which account or stage the task needs and whether it matches. Key unset: say it was skipped.

## 4. Branch and worktree ownership
```bash
git worktree list
git branch --show-current
```
Flag a branch checked out in another worktree (create a worktree instead of checking it out) and any dirty worktree.

## 5. Tracker
With a key given, read the issue's status and parent through the repo's `Tracker`; flag a shipped or human-only status such as one listed in `Human-only statuses`.

## Output
One table: check | ok / warn | evidence. End with the single first action.
