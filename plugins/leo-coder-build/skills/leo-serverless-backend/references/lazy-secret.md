# lazy-secret

**Rule:** Bind a secret only if every invocation reaches it; otherwise lazy-load.

**Why:** a bound-but-unset secret takes the whole serverless function down.

**Detection:** `$G 'getSecretLazy|createLazySecret' --include='*.ts' .`

**Kind:** code-helper · **Mode:** ASK

**Questions:** secret store (SSM, Secrets Manager, env); parameter path convention.

**Template:** `prereqs/templates/lazy-secret/get-secret-lazy.ts` (+ `get-secret-lazy.test.ts`)

**Adapt:** supply the fetcher.

**Where to place:** default `src/shared/secrets/`.

**How to implement:** copy; build one loader per rarely-used secret next to the client that needs it.

**Usage:**
```ts
const getWebhookSecret = createLazySecret(() => secretStore.get("/app/webhook"));
await getWebhookSecret();
```

**Verify:** `tsc --noEmit && test runner run get-secret-lazy`
