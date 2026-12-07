# biome-no-observability-assertions

**Rule:** Never spy on observability

**Why:** blocks `expect(captureException)`, `logSpy`, `consoleSpy` in tests.

**Detection:** `grep -lE 'no-observability-assertions' biome.json biome.jsonc 2>/dev/null`

**Kind:** lint-config · **Mode:** AUTO

**Template:** `templates/biome-no-observability-assertions/no-observability-assertions.grit` (keep templates in their original location; they are install artifacts)

**Adapt:** add the repo's own spy names to the regex.

**Where to place:** `biome-plugins/`; register under an override whose `includes` is the test globs, excluding the logger's own tests.

**How to implement:** 1. Copy. 2. Add override `{ "includes": ["**/*.test.{ts,tsx}"], "plugins": ["./biome-plugins/no-observability-assertions.grit"] }`.

**Usage:** `expect(captureException).toHaveBeenCalled()` fails lint; use `expect(logger.entries)` on a `RecordingLogger`.

**Verify:** lint a probe test file containing the banned line; expect one plugin diagnostic.
