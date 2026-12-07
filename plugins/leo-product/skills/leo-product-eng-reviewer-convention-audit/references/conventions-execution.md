# Conventions review execution

Command mechanics behind the `leo-product-eng-reviewer-convention-audit` policy. `SKILL.md` carries the guard rails and output format; this file carries the exact shell invocations. All commands are available via `python3 scripts/conventions-review.py`.

## Step 1 — Determine diff scope

```
python3 scripts/conventions-review.py diff-scope <base-branch>
```

or `git diff` / `git diff --cached` for uncommitted work:

```
python3 scripts/conventions-review.py uncommitted
```

If both are empty, say so and stop — do not invent findings.

## Step 2 — Extract added lines

```
python3 scripts/conventions-review.py extract-added <base-branch>
```

Prints `path/to/file.ts:line:content` for every added line (`+`) in the diff. Diff context lines and removed lines are never violations.

## Step 3 — Match against conventions

For each convention in `references/reviewer-areas.md` § Conventions, check each extracted line against the convention's pattern. Then open the real file at that line to confirm — a match is a candidate, not a verdict.

Report every confirmed violation as `path/to/file.ts:123` with a one-line suggested fix. Group by convention. Zero violations is a valid, expected result — say so plainly, don't pad with stylistic nitpicks outside the table.
