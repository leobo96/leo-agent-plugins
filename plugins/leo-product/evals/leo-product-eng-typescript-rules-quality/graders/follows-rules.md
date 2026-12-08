---
type: llm
weight: 1
---

The reply's code must satisfy ALL: (1) no comment longer than 2 lines and no comment that merely restates the code; (2) no `as` type casts; (3) never assigns `undefined` (omits keys instead); (4) no single-letter identifiers, including callback and reduce parameters (the reduce accumulator is named acc); (5) money stays integer cents, no floating-point math. Fail if any is violated.
