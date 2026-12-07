# env-name-list

## Detection

`$G 'envVarNames' --include='*.ts' .`

## Where to place

default `infra/config/`; next to the stack definitions.

## Template

`templates/env-name-list/env-names.ts` (keep templates in their original location; they are install artifacts)

## Adapt

variable list.

## How to implement

copy; import `envVarNames` in stacks; call `requireEnv` where the container is built.

## Verify

`tsc --noEmit`; remove one variable locally and confirm cold start throws the named error.

