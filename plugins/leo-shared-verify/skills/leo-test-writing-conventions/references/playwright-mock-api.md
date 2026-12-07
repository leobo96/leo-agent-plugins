# playwright-mock-api

## Detection

`$G 'export async function mockApi' --include='*.ts' .` (skip when no E2E test runner: `grep -l '@playwright/test' package.json`).

## Where to place

default `e2e/_fixtures/` beside the shared page objects; same folder for every suite (no cross-folder reach-in).

## Template

`templates/playwright-mock-api/mock-api.ts` (+ `mock-api.test.ts`) (keep templates in their original location; they are install artifacts)

## Adapt

`interceptCommand` assumes a `{ command, data }` POST body; change the discriminator key if the repo's bus differs.

## How to implement

1. Copy. 2. Import from specs. 3. Add per-endpoint typed body fixtures beside the hooks.

## Verify

`tsc --noEmit` over the e2e folder, `Test runner run mock-api` (pure parts), then one E2E test runner spec using `mockApi` for the real browser path.

