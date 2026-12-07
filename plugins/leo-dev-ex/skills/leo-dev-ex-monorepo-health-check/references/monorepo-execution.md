# Monorepo and dependencies execution

Command mechanics behind the `leo-dev-ex-monorepo-health-check` policy. `SKILL.md` carries the typechecking, dependency and Biome rules; this file carries the exact shell invocations.

## Typechecking

- **Force the root check:** `TURBO_FORCE=true` (or the repo's equivalent) when running the root `Typecheck command`, before claiming "0 errors". Turbo caches each package by its own input hash, so an untouched consumer stays cached-green against a contract that no longer compiles.

## Dependencies

- **Peer resolution:** Before claiming two packages share a major, read the resolution from the consuming package:
  ```bash
  node -p "require('<pkg>/node_modules/<dep>/package.json').version"
  ```
  Verify with the real edit and the package's own `tsc`, not a synthetic probe. A leftover old major is not "the upgrade failed" until you trace which importer wants it.

- **Never resolve a lockfile conflict by deleting it and running a plain `pnpm install`**: that floats every caret range and ships unrelated upgrades that surface as unrelated flaky tests.
  ```bash
  git checkout origin/<base> -- pnpm-lock.yaml
  pnpm install --lockfile-only
  git diff origin/<base> -- pnpm-lock.yaml | grep -E "^[+-]\s+specifier:"
  pnpm install --frozen-lockfile
  ```
  Every delta must be intentional.

- **Reverting a caret range does not downgrade the lock.** To pull a floated cluster back, reset the lockfile to the base and re-apply only genuine deltas. For one dep a transitive keeps floating, use an exact override pin; overriding a meta-package can break sub-package peer resolution, so lock-reset those instead.

- **Catalog/version drift** (a shared-version checker such as sherif): resolve to the higher version and check root overrides that may already force one.

- **Internal workspace packages expose files through `exports` subpaths, never a root barrel.** Tests and dev servers do not tree-shake, so a barrel loads every re-export (~15s cold measured). Use pattern exports with one string target per condition (no array fallbacks) and one extension per folder; ban the root with Biome `noRestrictedImports`. Published libraries keep one root barrel and `sideEffects: false`.

## Faster tsc

See `leo-product-eng-typescript-rules` → `references/tsc-build-performance.md` (per-symbol exports, flattened sub-barrels, measure 10 cold runs).

## Biome and Grit plugins

- **Prefer keeping Grit plugins out of the PR gate** (a repo whose gate runs them, see `leo-product-qa-test-architecture-rules` → `references/where-tests-run.md`, states so in its keys). They cost CPU on every node they match. Gate PRs with `biome check --skip=plugin` (built-in rules, seconds) and run `biome lint --only=plugin` post-push; skipped plugins do not turn their `biome-ignore lint/plugin` comments into unused-suppression warnings.
- **Measure each plugin's CPU before registering it:** a rule with zero hits is not free (one cost +21 CPU-s). Time `biome lint` with only that plugin against a no-plugin baseline in `user+sys`, and scope `includes` to the files it can match; rewriting the regex did not help, the cost is per node.
- **A plugin's severity lives in its `.grit` file.** A rule with existing hits that CI would fail on (`--error-on-warnings`) goes in as a `warn` copy until cleaned up; fixing every hit can mean thousands of files, so count them first.
- **A Grit `r"…"` must match the whole text:** wrap it in `(?s).*….*`. Dropping the wrappers silences the rule with no error, so re-run a bad/good fixture after any regex edit.
- **A `biome-ignore` covers the next node, or a `-start`/`-end` range,** so the comment can sit several lines above the flagged call; one for a rule that no longer runs fails `--error-on-warnings`.
