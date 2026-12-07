# glossary-module

## Detection

`$G 'satisfies Record<[A-Za-z]+, string>' --include='*.ts' .` and `find . -name 'glossary*' -not -path '*/node_modules/*'`

## Where to place

default module root `<module>/glossary.ts`; shared keys in the shared constants glossary.

## Template

`templates/glossary-module/glossary.ts` + `glossary.test.ts`. (keep templates in their original location; they are install artifacts)

## Adapt

format and keys.

## How to implement

1. Decide format. 2. Copy per module. 3. Route all JSX literals through `t(glossary.…)`.

## Verify

`Test runner run glossary`

