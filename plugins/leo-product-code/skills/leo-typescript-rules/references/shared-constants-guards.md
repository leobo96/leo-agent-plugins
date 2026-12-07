# shared-constants-guards

## Detection

`$G 'export function is[A-Z][A-Za-z]*Type\(value: unknown\): value is' --include='*.ts' .`

## Where to place

default `packages/constants/src/`; else `src/shared/constants/`. A package must be a workspace member declared once in the dependency catalog if several apps consume it.

## Template

`templates/shared-constants-guards/coverage.constants.ts` (the shape to copy per list). (keep templates in their original location; they are install artifacts)

## Adapt

replace the sample taxonomy.

## How to implement

1. Create the package/folder if absent (ASK). 2. Copy the shape per shared list. 3. Replace `xs.some(...)` call sites with the guard.

## Verify

`tsc --noEmit && grep -rn 'as const;' --include='*.constants.ts' <path> | head -3`

