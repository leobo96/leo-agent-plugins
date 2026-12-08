# `leo-guard-git-footguns.sh`

Blocks blanket staging and `git stash`: a blanket `git add` once pushed 206 unrelated files, and `git stash` loses untracked files.

Fires on `PreToolUse` (Bash matcher). Registered in `hooks/hooks.json`.

## What it does
```
git add -A | --all | -u | --update | .          # blocked (stage explicit paths)
git stash [push|pop|apply|drop|clear|save|-u]   # blocked (use a temp git worktree)
```

## What it leaves alone
- `git add <explicit paths>`
- `git stash list` and `git stash show`

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-guard-git-footguns.sh`

## Repo values
None — reads no vocabulary keys.

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
