# guard-module-cycles

**Rule:** Modules form a DAG

**Why:** type-only cycles type-check clean and break at module-init.

**Detection:** `$G 'stronglyConnectedComponents' --include='*.test.ts' .`

**Kind:** guard-test · **Mode:** ASK

**Template:** `templates/guard-module-cycles/module-cycles.test.ts` (keep templates in their original location; they are install artifacts)

**Adapt:** imports from `./guard-config` and `./guard-fs`.

**Where to place:** same `__tests__/` as the boundary guard.

**How to implement:** install `guard-module-boundary` first, then copy this file and fix its two relative imports.

**Usage:** red output `["orders <-> billing"]` names the cycle whole.

**Verify:** `Test runner run module-cycles`
