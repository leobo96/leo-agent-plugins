# Conventions review execution

Command mechanics behind the `leo-conventions-review` policy. `SKILL.md` carries the guard rails and output format; this file carries the exact shell invocations.

## Step 1 — Determine diff scope

```bash
git diff origin/<Base branch>...HEAD
```
or `git diff` / `git diff --cached` for uncommitted work.

If both are empty, say so and stop — do not invent findings.

## Step 3 — Grep the diff for convention violations

For each convention in `references/reviewer-areas.md` § Conventions, grep the diff's added lines:

```bash
git diff ... | grep '^+'
```

Then open the real file at that line to confirm — a `+` line grep hit is a candidate, not a verdict. Diff context lines and removed lines are never violations.

Report every confirmed violation as `path/to/file.ts:123` with a one-line suggested fix. Group by convention. Zero violations is a valid, expected result — say so plainly, don't pad with stylistic nitpicks outside the table.
