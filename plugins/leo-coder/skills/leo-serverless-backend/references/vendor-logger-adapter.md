# vendor-logger-adapter

**Rule:** Only one adapter file imports the error-reporting SDK.

**Why:** production implementation of `Logger`; the single vendor boundary.

**Detection:** `$G 'implements Logger' --include='*.ts' --exclude='*.test.ts' .` returning a file other than `RecordingLogger`/`NoopLogger`.

**Kind:** wrapper · **Mode:** ASK

**Questions:** vendor (error-reporting SDK, none yet); runtime (serverless needs `flush`); stage fingerprinting wanted.

**Template:** `prereqs/templates/vendor-logger-adapter/vendor-logger.adapter.ts`

**Adapt:** write the default client factory for the vendor at the `TODO(ask)`; keep it the only importer of the SDK.

**Where to place:** default `src/shared/logging/` beside `logger.port.ts`.

**How to implement:**
1. Choose vendor. 2. Copy. 3. Build `new VendorLogger(client)` at the composition root. 4. Install the biome rule exempting this file.

**Usage:**
```ts
const logger = new VendorLogger({ captureEvent: captureEvent, captureException: captureException, flush: flush });
logger.log("warning", "Skipped 2 of 10", { extra: { failures } });
```

**Verify:** `tsc --noEmit && grep -rln "@sentry/" --include='*.ts' --exclude-dir=node_modules src` lists only this file (and runtime init).
