# guard-module-boundary

## Detection

`$G 'deepImportsFromOutside|reached through its index' --include='*.test.ts' .`

## Where to place

default `<modulesDir>/__tests__/`; any folder the runner picks up.

## Template

`templates/guard-module-boundary/` (`guard-config.ts`, `guard-fs.ts`, `module-boundary.test.ts`; config and fs are shared by the three sibling guards). (keep templates in their original location; they are install artifacts)

## Adapt

set the `TODO(ask)` constants in `guard-config.ts`; change the sibling-guard imports `../guard-module-boundary/` to `./`.

## How to implement

1. Answer questions. 2. Copy the three files together. 3. Fix `guard-config.ts`. 4. Run once; fix real violations or list the deliberate ones in `ALLOWED_DEEP_PATHS`.

## Verify

`Test runner run module-boundary`, then plant a deep import in a scratch file and confirm red.

