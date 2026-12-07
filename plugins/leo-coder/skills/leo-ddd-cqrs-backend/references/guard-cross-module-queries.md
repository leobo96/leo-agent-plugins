# guard-cross-module-queries

**Rule:** A query joining another module's data belongs in composed views.

**Why:** cross-module reads inside a module make two modules mutually definable.

**Detection:** `$G 'crossModuleQueries|AWAITING_MOVE' --include='*.test.ts' .`

**Kind:** guard-test · **Mode:** ASK

**Questions:** (1) query-handler file suffix (`.qh.ts`); (2) is there a composed-views layer outside `modules/`; if not, skip this guard; (3) initial `AWAITING_MOVE` / `STAYS` lists.

**Template:** `prereqs/templates/guard-cross-module-queries/cross-module-queries.test.ts`

**Adapt:** suffix, lists, config imports.

**Where to place:** same `__tests__/`.

**How to implement:** install boundary config, copy, run once, seed `AWAITING_MOVE` with current offenders (the list only shrinks).

**Usage:** a handler importing `@app/modules/billing` from `orders` appears in red until moved or listed in `STAYS` with a reason.

**Verify:** `vitest run cross-module-queries`
