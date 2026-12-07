# internal-error

**Rule:** Static error messages, data in the context object

**Why:** gives `throw new InternalError("Order not found", { orderId })` a home so messages stay groupable.

**Detection:** `$G 'class InternalError' --include='*.ts' .`

**Kind:** code-helper · **Mode:** AUTO

**Template:** `templates/internal-error/internal-error.ts` (keep templates in their original location; they are install artifacts)

**Adapt:** if the repo has an error base class, extend it instead of `Error`.

**Where to place:** default `src/shared/errors/`; the folder of any existing error classes.

**How to implement:** 1. Copy. 2. Re-point importers (`dynamodb-update-expression`, wrapper) to the installed path.

**Usage:** ```ts
const order = await repo.find(userId, orderId);
if (order === undefined) throw new InternalError("Order not found", { orderId });
```

**Verify:** `grep -rn 'class InternalError' --include='*.ts' --exclude-dir=node_modules .`
