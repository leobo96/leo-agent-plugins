# `leo-report-dev-servers.sh`

Report-only: lists dev-server ports still listening when the session stops. It never kills anything, because other worktree sessions share those ports.

Fires on `Stop`. Registered in `hooks/hooks.json`.

## What it does
Prints a system message with the command, pid and port of listeners on 3000, 3001, 4000, 6006, 6007 and 6008.

## What it leaves alone
- Nothing listening: it stays silent

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-report-dev-servers.sh`

## Repo values
None — reads no vocabulary keys.

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
