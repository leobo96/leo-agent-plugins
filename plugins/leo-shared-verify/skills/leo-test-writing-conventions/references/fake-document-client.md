# fake-document-client

**Rule:** Repository tests use a fake client, never vi.mock of the cloud SDK

**Why:** a real `DatabaseDocument` whose unlisted calls throw, so a repo test fakes only what it reaches.

**Detection:** `$G 'fakeDocumentClient' --include='*.ts' .` (applies only when `@aws-sdk/lib-dynamodb` is a dependency: `grep -l lib-dynamodb package.json`).

**Kind:** test-double · **Mode:** AUTO

**Template:** `templates/fake-document-client/fake-document-client.ts` (+ `fake-document-client.test.ts`) (keep templates in their original location; they are install artifacts)

**Adapt:** none. Other stores: write the equivalent (`fakePgPool`) from the same idea.

**Where to place:** default `src/shared/testing/`; the repo's existing test-fixtures folder (`__fixtures__`, `test-utils`).

**How to implement:** 1. Copy. 2. Import it in each `*.dynamoRepo.test.ts`.

**Usage:** ```ts
const client = fakeDocumentClient({ query: async () => ({ Items: [row] }) });
const repo = new OrdersDynamoRepo({ db: new Db(client) });
expect(await repo.list("user-1")).toEqual([order]);
```

**Verify:** `tsc --noEmit && Test runner run fake-document-client`
