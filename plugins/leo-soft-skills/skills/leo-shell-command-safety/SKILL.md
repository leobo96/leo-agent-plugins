---
name: leo-shell-command-safety
description: Use when running destructive, long-running or background shell commands, builds, browser sweeps, writing hook scripts, editing env or secret files, or bulk-rewriting files outside git.
disable-model-invocation: true
---

# Shell safety

The one home of shell and environment hygiene; other skills link here instead of restating it.

## Commands

see `references/shell-safety-execution.md`.

## Files

see `references/shell-safety-execution.md`.

## Environment

see `references/shell-safety-execution.md`.

## Prod writes and destructive commands

- **No `pkill`/`killall` by name** (`leo-guard-prod-curl-pkill`): matches by process name and can kill another worktree session's servers. Kill by PID or port (`lsof -ti :<port>` gives the PID). Denied outright.
- **No curl writes to prod hosts** (`leo-guard-prod-curl-pkill`): when `LEO_PROD_HOST_PATTERN` is set, `curl` with `-X`/`-d`/`-F`/`-T` to a matching host asks for confirmation. Prod writes go through the internal-api migration flow.
- **No destructive AWS calls without confirmation** (`leo-guard-aws-stripe-destructive`): `delete-*`, `terminate-*`, `remove-*`, `purge-*`, `put-item`, `update-item`, `batch-write-item`, `empty-*`, `deregister-*` ask first. `aws s3 rm/rb/mv` and `aws s3 sync --delete` ask first. Confirm account and region (`aws sts get-caller-identity`).
- **No Stripe live-mode/write without confirmation** (`leo-guard-aws-stripe-destructive`): `--live`, `post`/`delete` to any path, or `stripe <resource> create|update|delete|cancel|del` ask first. Confirm test vs live and the target account.

## Lockfiles and migrations

- **No hand-edited lockfiles** (`leo-guard-lockfiles`): `pnpm-lock.yaml`, `package-lock.json`, `yarn.lock` — regenerate with the package manager instead of hand-editing. The hook asks before Write/Edit.
- **No tracked migration edits** (`leo-guard-lockfiles`): tracked files under `*/migrations/*` are not modified unless explicitly asked. The hook asks before Write/Edit.