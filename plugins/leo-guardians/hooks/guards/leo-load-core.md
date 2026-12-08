# `leo-load-core.sh`

Injects `rules/leo-constitution.md` (TypeScript preferences and the working agreement) as always-loaded context.

Fires on `SessionStart`. Registered in `hooks/hooks.json`.

## What it does
Reads `rules/leo-constitution.md` from the plugin root and returns it as `additionalContext`. Silent when the file is missing.

## What it leaves alone
- Nothing else; it carries no repo names (the rules point at the repo's conventions skills)

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-load-core.sh`

## Repo values
None — reads no vocabulary keys.

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
