# dynamodb-update-expression

**Rule:** Partial updates use a generated update expression with positional aliases.

**Why:** hand-rolled or slugged aliases collide on long names sharing a prefix.

**Detection:** `$G 'export function buildUpdateExpression' --include='*.ts' .` (skip when no database)

**Kind:** code-helper · **Mode:** AUTO

**Template:** `prereqs/templates/dynamodb-update-expression/update-expression.ts` (+ `update-expression.test.ts`)

**Adapt:** `InternalError` import.

**Where to place:** default `src/shared/database/`; the DB-wrapper package/folder.

**How to implement:**
1. Copy. 2. Re-point the `InternalError` import. 3. Use it in every repo `update`/`save`.

**Usage:**
```ts
const parts = buildUpdateExpression(removeUndefinedDeep(row), { skipKey: "id" });
await db.update({ TableName, Key: { id }, ...parts });
```

**Verify:** `tsc --noEmit && test runner run update-expression`
