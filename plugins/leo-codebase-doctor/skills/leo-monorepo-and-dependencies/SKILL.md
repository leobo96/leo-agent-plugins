# Monorepo and dependencies

## Typechecking

see `references/monorepo-execution.md`.

## Dependencies

- **Surface a new dependency as a decision before `pnpm add`** (`leo-engineering-principles`, Simplicity and scope).
- **A peer range is not what got installed.** pnpm satisfies a peer with the lowest fit and can nest a private copy. Before claiming two packages share a major, read the resolution from the consuming package (`node -p "require('<pkg>/node_modules/<dep>/package.json').version"`; the `.pnpm` directory name encodes resolved peers). Verify with the real edit and the package's own `tsc`, not a synthetic probe. A leftover old major is not "the upgrade failed" until you trace which importer wants it.
- **Never resolve a lockfile conflict by deleting it and running a plain `pnpm install`**: that floats every caret range and ships unrelated upgrades that surface as unrelated flaky tests. Check out the base's lockfile, run `pnpm install --lockfile-only`, check `git diff origin/<base> -- pnpm-lock.yaml | grep -E "^[+-]\s+specifier:"` so every delta is intentional, then `pnpm install --frozen-lockfile`.
- **Reverting a caret range does not downgrade the lock.** To pull a floated cluster back, reset the lockfile to the base and re-apply only genuine deltas. For one dep a transitive keeps floating, use an exact override pin; overriding a meta-package can break sub-package peer resolution, so lock-reset those instead.
- **Catalog/version drift** (a shared-version checker such as sherif): resolve to the higher version and check root overrides that may already force one.

- **Internal workspace packages expose files through `exports` subpaths, never a root barrel:** tests and dev servers do not tree-shake, so a barrel loads every re-export (~15s cold measured). Use pattern exports with one string target per condition (no array fallbacks) and one extension per folder; ban the root with Biome `noRestrictedImports`. Published libraries keep one root barrel and `sideEffects: false`.

## Faster tsc

See `leo-typescript-core` → `references/tsc-build-performance.md` (per-symbol exports, flattened sub-barrels, measure 10 cold runs).

## Biome and Grit plugins

see `references/monorepo-execution.md`.
