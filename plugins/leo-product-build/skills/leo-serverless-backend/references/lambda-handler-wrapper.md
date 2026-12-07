# lambda-handler-wrapper

## Detection

`$G 'export (const|function) (wrap[A-Za-z]*Handler|withserverless functionLogging)' --include='*.ts' .`

## Where to place

default `src/shared/lambda/`; the shared backend utils package.

## Template

`templates/lambda-handler-wrapper/wrap-handler.ts` (+ `wrap-handler.test.ts`) (env validation, error log, flush). (keep templates in their original location; they are install artifacts)

## Adapt

add auth/validation/response formatting at the `TODO(ask)`; `Logger` import.

## How to implement

1. Answer questions. 2. Copy. 3. Wrap every entry; keep `new Registry(...)` spelled out in the entry.

## Verify

`tsc --noEmit && Test runner run wrap-handler`

