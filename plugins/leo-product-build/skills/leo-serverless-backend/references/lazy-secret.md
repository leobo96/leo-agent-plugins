# lazy-secret

## Detection

`$G 'getSecretLazy|createLazySecret' --include='*.ts' .`

## Where to place

default `src/shared/secrets/`.

## Template

`templates/lazy-secret/get-secret-lazy.ts` (+ `get-secret-lazy.test.ts`) (keep templates in their original location; they are install artifacts)

## Adapt

supply the fetcher.

## How to implement

copy; build one loader per rarely-used secret next to the client that needs it.

## Verify

`tsc --noEmit && Test runner run get-secret-lazy`

