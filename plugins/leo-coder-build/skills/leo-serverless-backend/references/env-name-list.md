# env-name-list

**Rule:** A new env var is declared once in a central name list; validate at the composition root.

**Why:** one list feeds stack wiring, typings and cold-start validation.

**Detection:** `$G 'envVarNames' --include='*.ts' .`

**Kind:** config · **Mode:** ASK

**Questions:** IaC tool (SST, CDK, serverless); where stack code lives; how typings are generated.

**Template:** `prereqs/templates/env-name-list/env-names.ts`

**Adapt:** variable list.

**Where to place:** default `infra/config/`; next to the stack definitions.

**How to implement:** copy; import `envVarNames` in stacks; call `requireEnv` where the container is built.

**Usage:**
```ts
const env = requireEnv(["TABLE_NAME"]);
env("TABLE_NAME");
```

**Verify:** `tsc --noEmit`; remove one variable locally and confirm cold start throws the named error.
