# `leo-guard-force-push.sh`

Blocks force-push or deletion of the repo's long-lived branches (Base/Integration/Release branch keys from the repo's vocabulary, plus `main`/`master`) and `--no-verify` (or `commit -n`) on commit/push, since `--no-verify` skips the pre-push type-check hook.

Fires on `PreToolUse` (Bash matcher). Registered in `hooks/hooks.json`.

## What it blocks
- `git push --force`, `git push -f`, `git push --force-with-lease` targeting a protected branch
- `git push --delete <branch>`, `git push origin :branch` targeting a protected branch
- `git commit --no-verify` / `git commit -n`
- `git push --no-verify`
- Refspec-less force-push on staging / integration / release branches

## What it allows
- Plain push: `git push origin feat/x`
- Force-push to a feature branch: `git push --force-with-lease origin feat/x`
- `git commit -am x`
- `git push -n` (dry-run)

## Repo values
- `Base branch`, `Integration branch`, `Release branch` — read from the repo's vocabulary (instructions file `## Orchestrator`: `AGENTS.md`, else `CLAUDE.md`; then `.claude/repo-values.json`) (via `plugins/leo-guardians/hooks/leo-lib.sh`)
- Falls back to `main|master` plus static `staging|dev|develop` when unset

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-guard-force-push.sh`

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
- `plugins/leo-guardians/hooks/leo-lib.sh` — repo value helpers
