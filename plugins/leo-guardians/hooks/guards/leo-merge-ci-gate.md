# `leo-merge-ci-gate.sh`

Blocks `gh pr merge` while the PR's CI checks are pending or failing. Bypass only when Leo explicitly says to skip CI by appending `# skip-ci-gate`.

Fires on `PreToolUse` (Bash matcher). Registered in `hooks/hooks.json`.

## What it blocks
- `gh pr merge <n>` when CI checks are pending (`gh pr checks` exit 8)
- `gh pr merge <n>` when CI checks are failing (`gh pr checks` exit 1 with `fail` in output)

## What it allows
- `gh pr merge <n>` when CI checks pass (exit 0)
- `gh pr view <n>` (not a merge)
- Any `gh pr merge` command containing `# skip-ci-gate` or `--auto`
- `gh pr merge` with no checks reported (exit code 0 from `gh pr checks`)

## Output
Emits a `permissionDecision` of `deny` with a `permissionDecisionReason` when blocked.

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-merge-ci-gate.sh`

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
