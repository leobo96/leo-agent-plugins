# module-generator

**Rule:** New backend modules come from `pnpm gen:module`, never hand-written.

**Kind:** generator · **Mode:** ASK

**Default path:** `scripts/gen-module.ts` and `scripts/gen-module/` (templates, derive-names, file-plan, checklist, tests).

**Questions:** the import roots in `templates.ts` and the target folder layout; adapt them once, then run the generator's own tests.

**Install:** `python3 "$PLUGIN/bin/leo-install.py" install module-generator`, then add `"gen:module": "pnpm exec tsx scripts/gen-module.ts"` to the root `package.json`.

**Verify:** `test runner run scripts/gen-module`; a dry run of `pnpm gen:module demo-items --help` prints the derived names.
