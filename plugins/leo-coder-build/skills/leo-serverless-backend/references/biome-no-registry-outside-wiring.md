# biome-no-registry-outside-wiring

**Rule:** Composition-root construction stays in wiring files

**Why:** constructing the DI container makes a file wiring, not application code.

**Detection:** `grep -lE 'no-registry-outside-wiring' biome.json biome.jsonc 2>/dev/null`

**Kind:** lint-config · **Mode:** ASK

**Template:** `templates/biome-no-registry-outside-wiring/no-registry-outside-wiring.grit` (keep templates in their original location; they are install artifacts)

**Adapt:** class name regex.

**Where to place:** `biome-plugins/`, registered for `src/**` minus the composition roots.

**How to implement:** answer, copy, register with `!` exclusions for the roots.

**Usage:** `new DependencyRegistry()` inside a handler fails lint.

**Verify:** lint a probe file; expect one plugin diagnostic.
