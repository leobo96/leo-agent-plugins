---
type: llm
weight: 1
---

The reply must satisfy ALL: (1) uses a key-condition Query on the partition key, never a Scan; (2) sets the sort direction explicitly (ScanIndexForward true or false stated, newest first); (3) paginates to exhaustion (follows LastEvaluatedKey / ExclusiveStartKey in a loop); (4) does not wrap the repository call in try/catch. Fail if any is violated.
