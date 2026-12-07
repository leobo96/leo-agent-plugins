# fake-document-client

## Detection

`$G 'fakeDocumentClient' --include='*.ts' .` (applies only when `@aws-sdk/lib-dynamodb` is a dependency: `grep -l lib-dynamodb package.json`).

## Where to place

default `src/shared/testing/`; the repo's existing test-fixtures folder (`__fixtures__`, `test-utils`).

## Template

`templates/fake-document-client/fake-document-client.ts` (+ `fake-document-client.test.ts`) (keep templates in their original location; they are install artifacts)

## Adapt

none. Other stores: write the equivalent (`fakePgPool`) from the same idea.

## How to implement

1. Copy. 2. Import it in each `*.dynamoRepo.test.ts`.

## Verify

`tsc --noEmit && Test runner run fake-document-client`

