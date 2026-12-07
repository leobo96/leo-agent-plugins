# dynamodb-update-expression

**Rule:** Partial updates use a generated update expression

**Why:** hand-rolled or slugged aliases collide on long names sharing a prefix.

**Detection:** `$G 'export function buildUpdateExpression' --include='*.ts' .` (skip when no Database).

**Kind:** code-helper · **Mode:** AUTO

**Template:** `templates/dynamodb-update-expression/update-expression.ts` (+ `update-expression.test.ts`) (keep templates in their original location; they are install artifacts)

**Adapt:** `InternalError` import.

**Where to place:** default `src/shared/dynamodb/`; the DB-wrapper package/folder.

**How to implement:** 1. Copy. 2. Re-point the `InternalError` import. 3. Use it in every repo `update`/`save`.

**Usage:** ```ts
const parts = buildUpdateExpression(removeUndefinedDeep(row), { skipKey: "id" });
await db.update({ TableName, Key: { id }, ...parts });
```

**Verify:** `tsc --noEmit && Test runner run update-expression`
