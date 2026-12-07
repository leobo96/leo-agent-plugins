# guard-repository-naming

**Rule:** Implementations name the store; a bare .repo.ts is the interface

**Why:** a lint cannot see the correspondence between a filename and the class inside it.

**Detection:** `$G 'implementationFiles|DECLARES_REPOSITORY' --include='*.test.ts' .`

**Kind:** guard-test · **Mode:** ASK

**Template:** `templates/guard-repository-naming/repository-naming.test.ts` (keep templates in their original location; they are install artifacts)

**Adapt:** `MODULES_WITH_PERSISTENCE`, folder name, regexes.

**Where to place:** same `__tests__/` as the boundary guard.

**How to implement:** install `guard-module-boundary` config first, answer the questions, copy, run once and paste the reported module set into `MODULES_WITH_PERSISTENCE`.

**Usage:** `orders/implementations/orders.repo.ts` fails; rename to `orders.dynamoRepo.ts` and keep the interface in `core/repos/orders.repo.ts`.

**Verify:** `Test runner run repository-naming`
