# vitest-node-browser-split

**Rule:** Node and browser-mode Test runner configs split by filename

**Why:** otherwise the Node run fails on a missing `document` and the browser run re-runs Node tests.

**Detection:** `grep -lE '\*\.ct\.test\.tsx' Test runner*.ts Test runner.*.config.ts vite*.ts 2>/dev/null` (skip when the repo has no component tests).

**Kind:** config · **Mode:** ASK

**Template:** `templates/Test runner-node-browser-split/` (`Test runner.config.ts`, `Test runner.browser.config.ts`). (keep templates in their original location; they are install artifacts)

**Adapt:** browser block at the `TODO(ask)`; add the shared root config to turbo `globalDependencies`.

**Where to place:** package root of the app with components.

**How to implement:** copy both; add scripts `test` (node) and `test:ct` (`Test runner run -c Test runner.browser.config.ts`).

**Usage:** `Button.ct.test.tsx` runs only in the browser config; `price.test.ts` only in Node.

**Verify:** `Test runner run` and `Test runner run -c Test runner.browser.config.ts` each run only their own files.
