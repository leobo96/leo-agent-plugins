# notifier

**Rule:** Use the app's shared toast helper for mutation feedback; `onSuccess` and `onError` toasts are mandatory.

**Why:** a recordable port in front of the toast library.

**Detection:** `$G 'useToast|toast\.(success|error)|interface Notifier' --include='*.ts' --include='*.tsx' .`

**Kind:** wrapper · **Mode:** ASK

**Questions:** toast library (sonner, radix, custom); existing helper to adopt instead.

**Template:** `prereqs/templates/notifier/notifier.ts` (+ `notifier.test.ts`)

**Adapt:** implement over the toast library; expose via context.

**Where to place:** default `src/shared/notifier/`.

**How to implement:** if the repo already has a helper, skip and record its path; else copy and implement.

**Usage:**
```ts
useMutation({ mutationFn, onSuccess: () => notifier.success(glossary.saved), onError: () => notifier.error(glossary.failed) })
```

**Verify:** `tsc --noEmit && vitest run notifier`
