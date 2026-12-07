# vendor-logger-adapter

## Detection

`$G 'implements Logger' --include='*.ts' --exclude='*.test.ts' .` returning a file other than `RecordingLogger`/`NoopLogger`.

## Where to place

default `src/shared/logging/` beside `logger.port.ts`.

## Template

`templates/vendor-logger-adapter/vendor-logger.adapter.ts` (keep templates in their original location; they are install artifacts)

## Adapt

write the default client factory for the vendor at the `TODO(ask)`; keep it the only importer of the SDK.

## How to implement

1. Choose vendor. 2. Copy. 3. Build `new VendorLogger(client)` at the composition root. 4. Install `biome-no-vendor-sdk-import` exempting this file.

## Verify

`tsc --noEmit && grep -rln "@sentry/" --include='*.ts' --exclude-dir=node_modules src` lists only this file (and runtime init).

