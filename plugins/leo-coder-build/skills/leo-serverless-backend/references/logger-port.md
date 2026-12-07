# logger-port

**Rule:** Log through an injected Logger port; tests assert on a RecordingLogger

**Why:** one observability seam for domain code, recordable in tests, backed by a vendor adapter in production.

**Detection:** `$G 'class RecordingLogger' --include='*.ts' .` and `$G 'interface Logger' --include='*.ts' .`

**Kind:** wrapper · **Mode:** AUTO

**Template:** `templates/logger-port/logger.port.ts` (+ `logger.port.test.ts`) (keep templates in their original location; they are install artifacts)

**Adapt:** frontend-only repos delete `flush`; drop `fingerprint`/`user` if the vendor has no equivalent.

**Where to place:** default `src/shared/logging/`; in a monorepo, a shared package both apps import (`packages/*/src/logging/`).

**How to implement:** 1. Copy. 2. Export from the package/barrel the repo uses. 3. Install `vendor-logger-adapter` (ASK) as the production implementation.

**Usage:** ```ts
const logger = new RecordingLogger();
await new ImportHandler({ logger }).execute(input);
expect(logger.entries).toEqual([{ level: "warning", message: "Skipped unknown row", context: { extra: { row: 3 } } }]);
```

**Verify:** `tsc --noEmit && Test runner run logger.port`
