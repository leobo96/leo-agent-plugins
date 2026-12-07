# fake-document-client

**Rule:** Repository tests hand the repo a fake client instead of mocking the cloud SDK.

**Why:** a real cloud client whose unlisted calls throw, so a repo test fakes only what it reaches.

**Detection:** `$G 'fakeDocumentClient' --include='*.ts' .` (applies only when cloud SDK is a dependency: `grep -l cloud-sdk package.json`)

**Kind:** test-double · **Mode:** AUTO (skip if no cloud SDK)

**Template:** `prereqs/templates/fake-document-client/fake-document-client.ts` (+ `fake-document-client.test.ts`)

**Adapt:** none. Other stores: write the equivalent (`fakePgPool`) from the same idea.

**Where to place:** default `src/shared/testing/`; the repo's existing test-fixtures folder (`__fixtures__`, `test-utils`).

**How to implement:**
1. Copy. 2. Import it in each `*.dynamoRepo.test.ts`.

**Usage:**
```ts
const client = fakeDocumentClient({ query: async () => ({ Items: [row] }) });
const repo = new OrdersRepo({ db: new Db(client) });
expect(await repo.list("user-1")).toEqual([order]);
```

**Verify:** `tsc --noEmit && test runner run fake-document-client`
