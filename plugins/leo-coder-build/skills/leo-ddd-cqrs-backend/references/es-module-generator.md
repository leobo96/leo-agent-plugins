# es-module-generator

**Rule:** New event-sourced subdomains come from `pnpm gen:es-module`, never hand-written.

**Kind:** generator · **Mode:** ASK

**Requires:** `module-generator` (it imports `gen-module/derive-names`; the installer installs it first).

**Default path:** `scripts/gen-es-module.ts` and `scripts/gen-es-module/`

**Questions:** the import roots in the templates and the aggregate type registry the generator edits.

**Install:** `python3 "$PLUGIN/bin/leo-install.py" install es-module-generator`, then add `"gen:es-module": "pnpm exec tsx scripts/gen-es-module.ts"` to the root `package.json`.

**Verify:** `test runner run scripts/gen-es-module`; `pnpm gen:es-module checking-accounts --prefix chkacc --dry-run` prints the derived names.
