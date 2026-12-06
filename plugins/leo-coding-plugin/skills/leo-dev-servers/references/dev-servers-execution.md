# Dev servers — execution

Command mechanics behind the `leo-dev-servers` policy. `SKILL.md` carries the preflight rules, copy rules, and output format; this file carries the exact shell invocations.

## Absolute paths

```bash
P=$(git worktree list --porcelain | awk '/^worktree /{print $2; exit}')
W=$(git rev-parse --show-toplevel)
```

`P` is the primary checkout, `W` is the worktree. Run from `$W` for all worktree operations; never rely on shell cwd reverting between calls.

## Env files

```bash
cp -n <file> $W/
```

Copy what is missing, never overwrite. Present in `$W` means keep it.

## Preflight

```bash
lsof -p <pid> | grep cwd
```

Check a busy port's PID cwd to determine whether it's in the same worktree or another.

## Start servers

Run each server in the background from `$W`, leading with `pwd`. Wait with ONE blocking loop per server on its output file (no repeated polls). Kill a tool that never exits by PID (`leo-shell-safety`).
