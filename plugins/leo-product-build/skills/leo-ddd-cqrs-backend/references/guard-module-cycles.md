# guard-module-cycles

## Detection

`$G 'stronglyConnectedComponents' --include='*.test.ts' .`

## Where to place

same `__tests__/` as the boundary guard.

## Template

`templates/guard-module-cycles/module-cycles.test.ts` (keep templates in their original location; they are install artifacts)

## Adapt

imports from `./guard-config` and `./guard-fs`.

## How to implement

install `guard-module-boundary` first, then copy this file and fix its two relative imports.

## Verify

`Test runner run module-cycles`

