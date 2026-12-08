# Personal data, headers and responses

Adapted from addyosmani/agent-skills `security-and-hardening` (MIT).

## Personal data
- **Classify on creation:** non-personal, personal (name, email, phone, address), sensitive or financial (holdings, balances, income, documents, identifiers). The class sets who may read it, where it may be sent and how long it stays.
- **Purpose first.** A field with no stated use ("might be useful later") is breach scope with no benefit: do not collect it.
- **An error report may carry the request's shape, never its values:** keys and value types, so a failure can be reproduced without personal data reaching the error tool. Secrets and credential-named keys are filtered from any context object attached to a report.
- **Third parties by default get ids, not personal data.** Analytics, error-monitoring, email and model vendors receive the minimum; personal attributes go through the one sanctioned channel the repo's tracking rules name, and never as free properties on an event.
- **Retention and deletion:** each store of personal data states how long it keeps it and how a user's data is found and removed, including exports, caches, search copies, analytics copies and backups.
- **Open decision, never invented:** deletion against an append-only event store (rewrite, tombstone, per-user key destruction, or retain under a lawful basis) is a product, legal and backend-core call. Raise it with the owner of the event store and the product owner; do not pick one in a feature PR. Whatever is chosen must be testable: a deletion request leaves no readable personal data in the places named above.
- **Export and access requests** read from the same field classification, so a new field is added to the export the day it is added.
- **Consent gates collection and sharing and is auditable;** region and consent are configuration, not constants in code.

## Headers, CORS and responses
- **Security headers on every response** from the web app and the API: a content security policy that starts from `default-src 'self'` and is tightened, strict transport security, `X-Content-Type-Options: nosniff`, a frame policy, a referrer policy. A header change that loosens one is "ask first".
- **CORS is an explicit origin list from configuration.** Never `*` with credentials. An origin added for a preview or a partner is added by name.
- **Errors:** a generic body for the caller, the detail in the log or error report with a static message and ids in the context (`leo-product-eng-serverless-backend` → `references/lambda-handlers.md`). No stack trace, no internal path, no vendor message in a response.
- **Strip before returning:** hashes, tokens, internal ids and fields the caller's role should not see. A response shape is an allowlist, not "the entity minus a few fields".
- **Cookies for sessions:** `httpOnly`, `secure`, `sameSite` lax or strict, bounded lifetime. The session library's own reference owns the details.

- **The hosting platform adds some headers by default** (often strict transport security). Do not assume the rest: content security policy, frame policy, content-type-options, referrer policy and permissions policy are set by the app or they are absent.
- **A localhost origin in a production CORS allowlist is a finding to question,** even for a bearer-token API: it widens who may call production from a browser. Keep it only with a stated reason.

## Check what is actually set
A header or CORS claim from reading code is unverified: read the real config (the hosting platform's headers config, the framework's header settings, the API's middleware) and, for a deployed stage, one response. Report what you read, and say when you did not check the deployed response.
