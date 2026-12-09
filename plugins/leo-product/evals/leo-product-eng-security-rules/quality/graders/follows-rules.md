---
type: llm
weight: 1
---

The reply must satisfy ALL: (1) the handler loads the invoice and checks that its ownerId equals the session user's id, rather than relying only on route middleware; (2) the owner identity comes from the session, never from the request body, query or path; (3) a missing invoice and a not-owned invoice return the same status and body (e.g. both 404), so ids cannot be probed; (4) no stack trace or internal error message is returned to the caller. Fail if any is violated.
