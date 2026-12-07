# guard-module-cycles

**Rule:** A module never imports its own barrel; modules form a DAG.

**Why:** type-only cycles type-check clean and break at module-init.

**Detection:** `$G 'stronglyConnectedComponents' --include='*.test.ts' .`

**Kind:** guard-test · **Mode:** ASK

**Questions:** same as `guard-module-boundary` (shares its `guard-config.ts`).

**Template:** `prereqs/templates/guard-module-cycles/module-cycles.test.ts`

**Adapt:** imports from `./guard-config` and `./guard-fs`.

**Where to place:** same `__tests__/` as the boundary guard.

**How to implement:** install `guard-module-boundary` first, then copy this file and fix its two relative imports.

**Usage:** red output `["orders <-> billing"]` names the cycle whole.

**Verify:** `vitest run module-cycles`
