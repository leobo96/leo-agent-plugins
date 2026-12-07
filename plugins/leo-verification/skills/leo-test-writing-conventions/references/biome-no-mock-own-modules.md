# biome-no-mock-own-modules

**Rule:** Don't `vi.mock` your own modules.

**Why:** under `isolate: false` the first registered mock leaks into every later file.

**Detection:** `grep -lE 'no-mock-own-modules' biome.json biome.jsonc 2>/dev/null`

**Kind:** lint-config · **Mode:** ASK

**Questions:** workspace package scopes and path aliases that count as "own".

**Template:** `prereqs/templates/biome-no-mock-own-modules/no-mock-own-modules.grit`

**Adapt:** extend the regex with the repo's package names.

**Where to place:** `biome-plugins/`, registered for `**/*.test.{ts,tsx}`.

**How to implement:** answer, copy, register.

**Usage:** `vi.mock("../orders/repo")` fails; pass a fake through the constructor.

**Verify:** lint a probe test with `vi.mock("./x")`; expect one plugin diagnostic.
