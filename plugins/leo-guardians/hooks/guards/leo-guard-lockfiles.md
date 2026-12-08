# `leo-guard-lockfiles.sh`

Asks before a Write or Edit touches a lockfile (regenerate it with the package manager) or a tracked migration file (migrations are not modified unless asked).

Fires on `PreToolUse` (Edit|Write matcher). Registered in `hooks/hooks.json`.

## What it does
Returns a permission `ask` for `pnpm-lock.yaml`, `package-lock.json`, `yarn.lock`, and for a tracked file under a `migrations/` folder.

## What it leaves alone
- New files in `migrations/` (not yet tracked)
- Any other path

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-guard-lockfiles.sh`

## Repo values
None — reads no vocabulary keys.

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
