# vitest-node-browser-split

## Detection

`grep -lE '\*\.ct\.test\.tsx' Test runner*.ts Test runner.*.config.ts vite*.ts 2>/dev/null` (skip when the repo has no component tests).

## Where to place

package root of the app with components.

## Template

`templates/Test runner-node-browser-split/` (`Test runner.config.ts`, `Test runner.browser.config.ts`). (keep templates in their original location; they are install artifacts)

## Adapt

browser block at the `TODO(ask)`; add the shared root config to turbo `globalDependencies`.

## How to implement

copy both; add scripts `test` (node) and `test:ct` (`Test runner run -c Test runner.browser.config.ts`).

## Verify

`Test runner run` and `Test runner run -c Test runner.browser.config.ts` each run only their own files.

