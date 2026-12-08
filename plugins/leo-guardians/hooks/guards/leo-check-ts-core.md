# `leo-check-ts-core.sh`

Grep-level check of the TypeScript preferences in `rules/leo-constitution.md` on the file just edited: history in comments, comment blocks over 2 lines, possible `as` casts and assigning `undefined`. Heuristic and best-effort; the linter is the proper home for the cast and naming rules.

Fires on `PostToolUse` (Write|Edit matcher). Registered in `hooks/hooks.json`.

## What it does
Adds a context note listing the issues found in a `.ts` or `.tsx` file.

## What it leaves alone
- `.d.ts` files and every non-TypeScript file

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-check-ts-core.sh`

## Repo values
None — reads no vocabulary keys.

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
