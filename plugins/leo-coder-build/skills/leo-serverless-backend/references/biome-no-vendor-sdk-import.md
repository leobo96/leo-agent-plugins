# biome-no-vendor-sdk-import

**Rule:** Restrict the vendor SDK import to the adapter.

**Why:** lint backstop for the adapter boundary.

**Detection:** `grep -lE 'no-vendor-sdk-import|no-sentry-sdk-import' biome.json biome.jsonc 2>/dev/null`

**Kind:** lint-config · **Mode:** ASK

**Questions:** vendor package pattern(s); files allowed to import it (adapter, runtime init).

**Template:** `prereqs/templates/biome-no-vendor-sdk-import/no-vendor-sdk-import.grit`

**Adapt:** regex at the `TODO(ask)`.

**Where to place:** `biome-plugins/`.

**How to implement:** copy; add override `{ "includes": ["src/**", "!src/shared/logging/vendor-logger.adapter.ts"], "plugins": [...] }`.

**Usage:** `import * as VendorSDK from "@vendor/node"` in a route fails lint.

**Verify:** lint a probe file with the import; expect one plugin diagnostic.
