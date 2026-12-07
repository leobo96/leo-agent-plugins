# notifier

## Detection

`$G 'useToast|toast\.(success|error)|interface Notifier' --include='*.ts' --include='*.tsx' .`

## Where to place

default `src/shared/notifier/`.

## Template

`templates/notifier/notifier.ts` (+ `notifier.test.ts`) (keep templates in their original location; they are install artifacts)

## Adapt

implement over the toast library; expose via context.

## How to implement

if the repo already has a helper, skip and record its path; else copy and implement.

## Verify

`tsc --noEmit && Test runner run notifier`

