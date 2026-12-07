# `leo-guard-worktree-rm.sh`

Blocks foreground recursive deletes (`rm -rf`) that target a worktree path, so huge `node_modules` trees are not removed inline and timed out. The background form (`rm -rf ... >/dev/null 2>&1 &`) is allowed; verify removal afterward with `test -d`.

Fires on `PreToolUse` (Bash matcher). Registered in `hooks/hooks.json`.

## What it blocks
```
rm -rf /path/to/worktrees/x        # blocked
rm -rf /tmp/x                      # allowed (not a worktree)
rm -rf /path/to/worktrees/x &      # allowed (background)
```

## What it does not block
- `rm -rf` on any path that does not contain `worktrees`
- Background deletions (trailing `&`)

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-guard-worktree-rm.sh`

## Repo values
None — reads no `## Orchestrator` keys.

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
