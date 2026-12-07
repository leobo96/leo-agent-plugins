# vitest-node-browser-split

**Rule:** Node and browser-mode configs split by filename; each excludes the other's files.

**Why:** otherwise the Node run fails on a missing `document` and the browser run re-runs Node tests.

**Detection:** `grep -lE '\*\.ct\.test\.tsx' vitest*.ts vitest.*.config.ts vite*.ts 2>/dev/null` (skip when the repo has no component tests).

**Kind:** config · **Mode:** ASK

**Questions:** browser provider and browser; CSS pipeline plugin; storybook vitest plugin; task-runner cache inputs.

**Template:** `prereqs/templates/vitest-node-browser-split/` (`vitest.config.ts`, `vitest.browser.config.ts`).

**Adapt:** browser block at the `TODO(ask)`; add the shared root config to turbo `globalDependencies`.

**Where to place:** package root of the app with components.

**How to implement:** copy both; add scripts `test` (node) and `test:ct` (`test runner run -c vitest.browser.config.ts`).

**Usage:** `Button.ct.test.tsx` runs only in the browser config; `price.test.ts` only in Node.

**Verify:** `test runner run` and `test runner run -c vitest.browser.config.ts` each run only their own files.
