# `leo-guard-new-suppression.sh`

Warns when a Write or Edit adds a `biome-ignore`, `@ts-ignore`, `@ts-expect-error`, `eslint-disable`, or a skipped test (`.skip`, `.fixme`, `xit`). It never blocks: it adds a reminder to the agent's context to fix the cause or report why the suppression stays.

Fires on `PostToolUse` (Write|Edit matcher). Registered in `hooks/hooks.json`.

## What it does
For a tracked JS/TS file it reads the added lines of `git diff -U0`; for a new file it reads the whole file. A match produces `additionalContext` with up to 3 matching lines.

## What it leaves alone
- Non-JS/TS files
- Suppressions that were already in the file
- Everything else (no decision is returned)

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-guard-new-suppression.sh`

## Repo values
None.

## Related
- `plugins/leo-guardians/hooks/hooks.json` - hook registration
- `leo-product-eng-reviewer-convention-audit/references/gate-integrity.md` - the review-time check for the same moves
