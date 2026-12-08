# Threat model and resource ownership

Adapted from addyosmani/agent-skills `security-and-hardening` (MIT).

## Five-minute threat model
1. **Trust boundaries:** every place data you did not produce enters: HTTP requests and query strings, webhooks, queue and event messages, scheduled imports, vendor API responses, uploaded files, model output, and values that only look internal because another process wrote them.
2. **Assets:** what is worth stealing or breaking: credentials, financial and personal data, money movement, admin actions, other users' records.
3. **STRIDE, one line per boundary:**

| Threat | Ask | Typical mitigation |
|---|---|---|
| Spoofing | Can someone act as another user or service? | Authentication, signature verification |
| Tampering | Can data be altered in transit or at rest? | Schema validation, integrity checks, conditional writes |
| Repudiation | Can an action be denied later? | An audit event for security-relevant actions |
| Information disclosure | Can data leak to the wrong user or log? | Ownership checks, field allowlists, generic errors |
| Denial of service | Can it be overwhelmed or made expensive? | Size and rate caps, bounded reads, timeouts |
| Elevation of privilege | Can a user gain rights they should not have? | Resource-level authorization, least privilege |

4. **Abuse cases:** for each use case write "how would I misuse this?" and turn the likeliest into the first test.

Record the result as findings (threat, likelihood, impact, mitigated or not) in the plan or PR description, not as a new file.

## Resource ownership checklist
For each handler that takes an id from the request:
- [ ] The record is loaded by id, then its owner is compared with the caller from the session.
- [ ] The id of the caller is never read from the body, path or query.
- [ ] Not found and not yours return the same response.
- [ ] A write checks ownership before changing anything, and the change is conditional on the same owner where the store allows it.
- [ ] A list is scoped by owner in the key condition or query; no fetch-all-then-filter.
- [ ] Bulk and batch endpoints check every id, not the first.
- [ ] A role that widens access (support, admin) is checked by permission, and its use is an audit event.
- [ ] A denied test exists: a second user's id gets the not-found shape and nothing changes.
- [ ] A background job or listener acting for a user takes the owner from the event, and re-checks it when the event carries only a record id.

## When the key is the owner
Where the store key or partition is the owner id and every module call receives the session user id, a read of another user's id finds nothing and the not-found response is already uniform: the check is the key. Verify it per module, not once:
- [ ] The get and the list both use the owner in the key (a get by record id alone, or a list by a non-owner index, is the exception).
- [ ] Cross-user reads (a method that lists every user holding an asset, a batch job's reader) stay out of request handlers and are reachable only from jobs and listeners.
- [ ] A new secondary index or composed view still carries the owner in its key condition.

## Delegated access
A header or claim that lets one actor act as another (support, advisor, admin) is checked before any handler runs, by role, and every use writes an audit record with actor, target, method, path and time, never the body. Verify the check cannot be skipped by a route that does not run the shared middleware.

## Where it goes wrong
- A route guarded by a role middleware and nothing else: any user with the role reads any record.
- An update that loads the record to check, then writes by id in a separate step with no condition: a swap between the two steps changes another user's record.
- A composed view that joins another module's data without the owner filter that module applies.
- A count, a total or an error message that reveals records the caller cannot see.
