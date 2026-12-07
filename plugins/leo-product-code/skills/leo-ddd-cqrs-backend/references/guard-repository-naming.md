# guard-repository-naming

## Detection

`$G 'implementationFiles|DECLARES_REPOSITORY' --include='*.test.ts' .`

## Where to place

same `__tests__/` as the boundary guard.

## Template

`templates/guard-repository-naming/repository-naming.test.ts` (keep templates in their original location; they are install artifacts)

## Adapt

`MODULES_WITH_PERSISTENCE`, folder name, regexes.

## How to implement

install `guard-module-boundary` config first, answer the questions, copy, run once and paste the reported module set into `MODULES_WITH_PERSISTENCE`.

## Verify

`Test runner run repository-naming`

