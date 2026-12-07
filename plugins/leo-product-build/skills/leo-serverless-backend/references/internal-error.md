# internal-error

## Detection

`$G 'class InternalError' --include='*.ts' .`

## Where to place

default `src/shared/errors/`; the folder of any existing error classes.

## Template

`templates/internal-error/internal-error.ts` (keep templates in their original location; they are install artifacts)

## Adapt

if the repo has an error base class, extend it instead of `Error`.

## How to implement

1. Copy. 2. Re-point importers (`dynamodb-update-expression`, wrapper) to the installed path.

## Verify

`grep -rn 'class InternalError' --include='*.ts' --exclude-dir=node_modules .`

