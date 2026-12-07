# notifier

**Rule:** Use the app's shared toast helper for mutation feedback

**Why:** a recordable port in front of the toast library.

**Detection:** `$G 'useToast|toast\.(success|error)|interface Notifier' --include='*.ts' --include='*.tsx' .`

**Kind:** wrapper · **Mode:** ASK

**Template:** `templates/notifier/notifier.ts` (+ `notifier.test.ts`) (keep templates in their original location; they are install artifacts)

**Adapt:** implement over the toast library; expose via context.

**Where to place:** default `src/shared/notifier/`.

**How to implement:** if the repo already has a helper, skip and record its path; else copy and implement.

**Usage:** `useMutation({ mutationFn, onSuccess: () => notifier.success(glossary.saved), onError: () => notifier.error(glossary.failed) })`

**Verify:** `tsc --noEmit && Test runner run notifier`
