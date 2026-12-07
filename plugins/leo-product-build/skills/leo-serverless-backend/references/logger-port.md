# logger-port

## Detection

`$G 'class RecordingLogger' --include='*.ts' .` and `$G 'interface Logger' --include='*.ts' .`

## Where to place

default `src/shared/logging/`; in a monorepo, a shared package both apps import (`packages/*/src/logging/`).

## Template

`templates/logger-port/logger.port.ts` (+ `logger.port.test.ts`) (keep templates in their original location; they are install artifacts)

## Adapt

frontend-only repos delete `flush`; drop `fingerprint`/`user` if the vendor has no equivalent.

## How to implement

1. Copy. 2. Export from the package/barrel the repo uses. 3. Install `vendor-logger-adapter` (ASK) as the production implementation.

## Verify

`tsc --noEmit && Test runner run logger.port`

