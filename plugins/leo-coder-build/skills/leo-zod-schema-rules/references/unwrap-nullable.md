# unwrap-nullable

**Rule:** Commands: ADD = required half + `unwrapNullable(nullable half)`, never `.partial()`.

**Why:** peels `.nullable()` per field and applies `.optional()`, so a stated null is distinguishable from a value.

**Detection:** `$G 'export (function|const) unwrapNullable' --include='*.ts' .`

**Kind:** code-helper · **Mode:** AUTO

**Template:** `prereqs/templates/unwrap-nullable/unwrap-nullable.ts` (+ `.test.ts`)

**Adapt:** nothing but the install location; schema library v3 repos replace the type reference with the v3 equivalent and `z.optional(x)` with `x.optional()`.

**Where to place:** default `src/shared/schemas/`; next to the repo's other shared schemas (`grep -rl "from \"schema-library\"" --include='*.ts'` and take the shared/common folder). Override via `.claude/prereqs.json`.

**How to implement:**
1. Copy both files. 2. Fix the schema library major version as above. 3. Add the test to the runner's include (default globs already match `*.test.ts`).

**Usage:**
```ts
const addCommand = xRequiredSchema.extend(unwrapNullable(xNullableSchema).shape);
addCommand.safeParse({ note: null }).success; // false: absent or a value, never null
```

**Verify:** `test runner run unwrap-nullable`
