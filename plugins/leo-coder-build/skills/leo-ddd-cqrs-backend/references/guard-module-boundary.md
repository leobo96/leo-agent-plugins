# guard-module-boundary

**Rule:** index.ts is the only door; a guard test asserts no outside deep imports

**Why:** Linter cannot match a path alias reliably; a test proves nothing reaches past a module's index.

**Detection:** `$G 'deepImportsFromOutside|reached through its index' --include='*.test.ts' .`

**Kind:** guard-test · **Mode:** ASK

**Template:** `templates/guard-module-boundary/` (`guard-config.ts`, `guard-fs.ts`, `module-boundary.test.ts`; config and fs are shared by the three sibling guards). (keep templates in their original location; they are install artifacts)

**Adapt:** set the `TODO(ask)` constants in `guard-config.ts`; change the sibling-guard imports `../guard-module-boundary/` to `./`.

**Where to place:** default `<modulesDir>/__tests__/`; any folder the runner picks up.

**How to implement:** 1. Answer questions. 2. Copy the three files together. 3. Fix `guard-config.ts`. 4. Run once; fix real violations or list the deliberate ones in `ALLOWED_DEEP_PATHS`.

**Usage:** failing output lists offenders, e.g. `["src/jobs/run.ts"]`, for `import { Repo } from "@app/modules/orders/internal/repo"`.

**Verify:** `Test runner run module-boundary`, then plant a deep import in a scratch file and confirm red.
