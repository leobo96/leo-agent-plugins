# fe-logger-context

## Detection

`$G 'useLogger' --include='*.tsx' --include='*.ts' .` and `$G 'createContext<Logger' --include='*.tsx' .`

## Where to place

default `src/shared/logging/`; beside `logger-port`.

## Template

`templates/fe-logger-context/logger-context.tsx` (+ `logger-context.test.tsx`) (keep templates in their original location; they are install artifacts)

## Adapt

import path of `logger.port`.

## How to implement

1. Copy. 2. Mount `<LoggerProvider logger={vendorLogger}>` at the app root. 3. Register `NoopLoggerProvider` in `test-providers`.

## Verify

`tsc --noEmit && Test runner run logger-context`; the test needs the automatic JSX runtime.

