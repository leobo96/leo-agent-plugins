# Pre-PR execution

Command mechanics behind the `leo-platform-pr-hygiene-gate` policy. `SKILL.md` carries the guard rails and checks; this file carries the exact shell invocations.

## Steps (run one at a time, bare, in the foreground, long timeout)

1. **Typecheck.** The repo's `Typecheck command`, all packages, from the root, never filtered. With `Typecheck policy` `pre-push hook`, skip it and say so.

2. **Lint.** The repo's Lint command (vocabulary key). If it autofixes (e.g. `pnpm lint`), run its check-only form instead (e.g. `pnpm exec biome check .`) so nothing is rewritten.

3. **Dead-code.** The repo's Dead-code command (vocabulary key; e.g. `pnpm knip` and `pnpm sherif`, one step each).

4. **Git state.** `git status --porcelain` (dirty?). Current branch vs `origin/<branch>`. Base is the repo's `Base branch` (vocabulary key).

## PR body checks (when `$ARGUMENTS` names a PR number or body file)
Read `references/pr-body.md` and run the checks there, adding one row per check to the table. With `$ARGUMENTS` and nothing else asked, run only those checks.

## Reviewer
Then dispatch one engineering reviewer (strong model, read-only); it applies the backend, copy and secrets checklists the diff needs. Add its verdict to the table.

## Output
Table: step | pass/fail | first failing line (`error TS…`, `Failed:`, `ELIFECYCLE`). If something could not run, say why and what stays unverified. End with the single first fix.
