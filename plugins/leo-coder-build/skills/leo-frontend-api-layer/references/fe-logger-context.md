# fe-logger-context

**Rule:** Report through an injected logger; tests wrap with a recording logger

**Why:** hooks and components get the Logger from context, never the vendor SDK.

**Detection:** `$G 'useLogger' --include='*.tsx' --include='*.ts' .` and `$G 'createContext<Logger' --include='*.tsx' .`

**Kind:** wrapper · **Mode:** AUTO

**Template:** `templates/fe-logger-context/logger-context.tsx` (+ `logger-context.test.tsx`) (keep templates in their original location; they are install artifacts)

**Adapt:** import path of `logger.port`.

**Where to place:** default `src/shared/logging/`; beside `logger-port`.

**How to implement:** 1. Copy. 2. Mount `<LoggerProvider logger={vendorLogger}>` at the app root. 3. Register `NoopLoggerProvider` in `test-providers`.

**Usage:** ```tsx
const logger = useLogger();
const submit = useMutation({ mutationFn, onError: (error) => logger.error(error, { tags: { feature: "invoice" } }) });
// test: render(<LoggerProvider logger={recording}><Form /></LoggerProvider>)
```

**Verify:** `tsc --noEmit && Test runner run logger-context`; the test needs the automatic JSX runtime.
