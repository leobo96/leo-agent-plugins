# `leo-guard-prod-curl-pkill.sh`

Asks before destructive prod writes, and denies (no prompt) `pkill`/`killall` by process name.

Fires on `PreToolUse` (Bash matcher). Registered in `hooks/hooks.json`.

## What it asks about
- `curl` writes (`-X POST|PUT|PATCH|DELETE`, `-d|--data`, `-F|--form`, `-T|--upload-file`) to prod hosts matching `$LEO_PROD_HOST_PATTERN` (unset = skip)
- Example: `curl -X POST https://api.acme.io/x`

## What it denies (no prompt)
- `pkill` / `killall` — matches by process name and can kill another worktree session's servers. Kill by PID or port instead: `lsof -ti :<port>` gives the PID.
- Example: `pkill node`

## Output
Emits a `permissionDecision` of `ask` or `deny` with a `permissionDecisionReason`.

## Env
- `LEO_PROD_HOST_PATTERN` — regex of prod hostnames. Unset means the curl-write rule is skipped.

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-guard-prod-curl-pkill.sh`

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
