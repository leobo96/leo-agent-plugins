# pre-push-typecheck

## Detection

`grep -lE 'check|typecheck|tsc' .husky/pre-push lefthook.yml .git/hooks/pre-push 2>/dev/null`

## Where to place

default `.husky/pre-push`; `lefthook.yml` or `.git/hooks/pre-push` otherwise.

## Template

`templates/pre-push-typecheck/pre-push` (keep templates in their original location; they are install artifacts)

## Adapt

`CHECK_COMMAND`.

## How to implement

copy, `chmod +x`, set the command; do not weaken an existing hook, append instead.

## Verify

run `sh .husky/pre-push` bare and read the tool's own exit report (never through a pipe or a trailing echo).

