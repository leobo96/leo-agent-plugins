# internal-error

**Rule:** `throw new InternalError("Order not found", { orderId })` — static error messages with data in the context object.

**Why:** gives errors a home so messages stay groupable across the codebase.

**Detection:** `$G 'class InternalError' --include='*.ts' .`

**Kind:** code-helper · **Mode:** AUTO

**Template:** `prereqs/templates/internal-error/internal-error.ts`

**Adapt:** if the repo has an error base class, extend it instead of `Error`.

**Where to place:** default `src/shared/errors/`; the folder of any existing error classes.

**How to implement:**
1. Copy `prereqs/templates/internal-error/internal-error.ts`.
2. Re-point importers (`dynamodb-update-expression`, wrapper) to the installed path.

**Usage:**
```ts
const order = await repo.find(userId, orderId);
if (order === undefined) throw new InternalError("Order not found", { orderId });
```

**Verify:** `grep -rn 'class InternalError' --include='*.ts' --exclude-dir=node_modules .`
