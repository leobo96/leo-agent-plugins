# `leo-guard-aws-stripe-destructive.sh`

Asks before destructive `aws` verbs and Stripe live-mode/write calls.

Fires on `PreToolUse` (Bash matcher). Registered in `hooks/hooks.json`.

## What it asks about
- Destructive `aws` calls: `delete-*`, `terminate-*`, `remove-*`, `purge-*`, `put-item`, `update-item`, `batch-write-item`, `empty-*`, `deregister-*`
- Destructive `aws s3` calls: `rm`, `rb`, `mv`, and `sync ... --delete`
- Stripe writes or live-mode calls: `stripe customers create --live`, `stripe ... post /...`, `stripe ... create|update|delete|cancel|del`

## What it allows (silent)
- Read-only `aws` calls: `aws sts get-caller-identity`
- `aws` reads with global flags: `aws --no-cli-pager dynamodb --profile x scan ...`

## Output
Emits a `permissionDecision` of `ask` with a `permissionDecisionReason`.

## Where it lives
`plugins/leo-guardians/hooks/guards/leo-guard-aws-stripe-destructive.sh`

## Related
- `plugins/leo-guardians/hooks/hooks.json` — hook registration
