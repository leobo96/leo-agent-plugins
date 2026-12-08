# `leo-report-push-sha.sh`

After a `git push`, reports the pushed commit SHA and the CI lookup that avoids stale runs. The SHA is read from git's own `old..new  src -> dst` output line, because the session cwd is often a different checkout than the one pushed.

Fires on `PostToolUse` (Bash matcher). Registered in `hooks/hooks.json`.

## What it does
Adds a context note: `Pushed <branch> = <sha>. CI: gh run list --commit <sha>`.

## What it leaves alone
- Any command that is not a `git push`, and a push that printed no update line

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-report-push-sha.sh`

## Repo values
None — reads no vocabulary keys.

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
