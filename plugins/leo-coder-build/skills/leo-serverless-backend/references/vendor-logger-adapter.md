# vendor-logger-adapter

**Rule:** Only the logger adapter imports the error-reporting SDK

**Why:** production implementation of `Logger`; the single vendor boundary.

**Detection:** `$G 'implements Logger' --include='*.ts' --exclude='*.test.ts' .` returning a file other than `RecordingLogger`/`NoopLogger`.

**Kind:** wrapper · **Mode:** ASK

**Template:** `templates/vendor-logger-adapter/vendor-logger.adapter.ts` (keep templates in their original location; they are install artifacts)

**Adapt:** write the default client factory for the vendor at the `TODO(ask)`; keep it the only importer of the SDK.

**Where to place:** default `src/shared/logging/` beside `logger.port.ts`.

**How to implement:** 1. Choose vendor. 2. Copy. 3. Build `new VendorLogger(client)` at the composition root. 4. Install `biome-no-vendor-sdk-import` exempting this file.

**Usage:** ```ts
const logger = new VendorLogger({ captureEvent: Error monitoring.captureEvent, captureException: Error monitoring.captureException, flush: Error monitoring.flush });
logger.log("warning", "Skipped 2 of 10", { extra: { failures } });
```

**Verify:** `tsc --noEmit && grep -rln "@sentry/" --include='*.ts' --exclude-dir=node_modules src` lists only this file (and runtime init).
