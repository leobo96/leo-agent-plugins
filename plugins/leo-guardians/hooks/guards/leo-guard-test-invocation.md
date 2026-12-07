# `leo-guard-test-invocation.sh`

Blocks watch-mode `pnpm test-ct`, which never exits. Test commands should be run one-shot (e.g. `vitest run --project=<name> <file>` or `test-ct:ci`).

Fires on `PreToolUse` (Bash matcher). Registered in `hooks/hooks.json`.

## What it blocks
- `pnpm test-ct` (and `pnpm run test-ct`, `pnpm -C <dir> test-ct`) — watch mode, never exits

## What it allows
- `pnpm exec vitest run ...`
- `pnpm exec playwright test --workers=1 ...`
- Any non-watch test command

## Exit behavior
- Blocked command → exit code `2`, message to stderr
- Allowed command → exit code `0`, silent

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-guard-test-invocation.sh`

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
