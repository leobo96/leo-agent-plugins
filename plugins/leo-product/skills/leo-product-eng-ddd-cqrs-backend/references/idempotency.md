# Idempotency for commands and webhooks

Adapted from addyosmani/agent-skills `api-and-interface-design` (MIT); rewritten for a store with conditional writes, not SQL. Vendor adapters still follow the repo's `INTEGRATIONS_GUIDE.md` (`third-party-integrations.md`); this covers the handler side.

- **Derive the key from intent**, not from a random value per attempt: the vendor event id for a webhook, the client-sent key or a hash of (actor, operation, target) for a command.
- **Claim the key atomically before doing the work** with a conditional write that fails when the key exists (a conditional put on the key, or a unique constraint). Check-then-write races under concurrent delivery.
- **Store a hash of the payload with the key.** The same key with a different payload is a client bug: reject it (422), never replay the old result.
- **Three states, not two:** `in-flight`, `done` (store the result and replay it), `unknown` (the worker died after the side effect and before recording it). A duplicate that finds `in-flight` waits or returns a retryable response; it never runs the work again. `unknown` is reconciled against the vendor, not retried blind.
- **A side effect that cannot be undone** (a charge, an email, an event append) happens after the claim, and its own idempotency key goes to the vendor.
- **Keep keys at least as long as the longest redelivery window** (the vendor's retry horizon, plus the queue's retention), then expire them.
- **Test the three paths:** a duplicate after `done`, a duplicate while `in-flight`, and the same key with a changed payload.
