# guard-cross-module-queries

## Detection

`$G 'crossModuleQueries|AWAITING_MOVE' --include='*.test.ts' .`

## Where to place

same `__tests__/`.

## Template

`templates/guard-cross-module-queries/cross-module-queries.test.ts` (keep templates in their original location; they are install artifacts)

## Adapt

suffix, lists, config imports.

## How to implement

install boundary config, copy, run once, seed `AWAITING_MOVE` with current offenders (the list only shrinks).

## Verify

`Test runner run cross-module-queries`

