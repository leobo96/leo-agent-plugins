# Dev servers — execution

Command mechanics behind the `leo-soft-skills-dev-servers` policy. `SKILL.md` carries the preflight rules, copy rules, and output format; this file carries the exact shell invocations. All commands are available via `python3 scripts/dev-servers.py`.

## Absolute paths

```
python3 scripts/dev-servers.py --worktrees
```

Prints `PRIMARY=<path>` (the primary checkout) and `CURRENT=<path>` (the worktree the session works in). Run from `$CURRENT` for all worktree operations; never rely on shell cwd reverting between calls.

## Env files

```
python3 scripts/dev-servers.py --copy-env <file> <worktree-dir>
```

Copy what is missing, never overwrite (`cp -n` equivalent). Prints `COPIED=<path>` or `EXISTS=<path>`. Present in the worktree means keep it.

## Preflight

```
python3 scripts/dev-servers.py --port-cwd <pid>
```

Prints `CWD=<path>` for a busy port's PID. Check whether it's in the same worktree or another.

## Start servers

Run each server in the background from `CURRENT`, leading with `pwd`. Wait with ONE blocking loop per server on its output file (no repeated polls). Kill a tool that never exits by PID (`plugins/leo-guardians/hooks/guards/leo-guard-prod-curl-pkill.sh`).
