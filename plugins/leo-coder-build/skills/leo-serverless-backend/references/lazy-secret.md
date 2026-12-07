# lazy-secret

**Rule:** Bind a secret only if every invocation reaches it; else lazy-load

**Why:** a bound-but-unset secret takes the whole Lambda down.

**Detection:** `$G 'getSecretLazy|createLazySecret' --include='*.ts' .`

**Kind:** code-helper · **Mode:** ASK

**Template:** `templates/lazy-secret/get-secret-lazy.ts` (+ `get-secret-lazy.test.ts`) (keep templates in their original location; they are install artifacts)

**Adapt:** supply the fetcher.

**Where to place:** default `src/shared/secrets/`.

**How to implement:** copy; build one loader per rarely-used secret next to the client that needs it.

**Usage:** `const getWebhookSecret = createLazySecret(() => ssm.get("/app/webhook")); await getWebhookSecret();`

**Verify:** `tsc --noEmit && Test runner run get-secret-lazy`
