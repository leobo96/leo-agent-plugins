# dynamodb-update-expression

## Detection

`$G 'export function buildUpdateExpression' --include='*.ts' .` (skip when no Database).

## Where to place

default `src/shared/dynamodb/`; the DB-wrapper package/folder.

## Template

`templates/dynamodb-update-expression/update-expression.ts` (+ `update-expression.test.ts`) (keep templates in their original location; they are install artifacts)

## Adapt

`InternalError` import.

## How to implement

1. Copy. 2. Re-point the `InternalError` import. 3. Use it in every repo `update`/`save`.

## Verify

`tsc --noEmit && Test runner run update-expression`

