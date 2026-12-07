# unwrap-nullable

## Detection

`$G 'export (function|const) unwrapNullable' --include='*.ts' .`

## Where to place

default `src/shared/schemas/`; next to the repo's other shared Schema library schemas (`grep -rl "from \"Schema library\"" --include='*.ts'` and take the shared/common folder). Override via `.claude/prereqs.json`.

## Template

`templates/unwrap-nullable/unwrap-nullable.ts` (+ `.test.ts`) (keep templates in their original location; they are install artifacts)

## Adapt

nothing but the install location; Schema library v3 repos replace `z.core.$Schema libraryType` with `z.Schema libraryTypeAny` and `z.optional(x)` with `x.optional()`.

## How to implement

1. Copy both files. 2. Fix the Schema library major as above. 3. Add the test to the runner's include (default globs already match `*.test.ts`).

## Verify

`Test runner run unwrap-nullable`

