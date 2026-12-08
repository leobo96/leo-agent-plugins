---
name: leo-product-eng-security-rules
description: Use when writing or reviewing code that takes untrusted input, loads a record for a caller, stores or sends personal data, sets headers or CORS, or adds a dependency; threat model and resource-ownership rules.
---

# Security rules

Adapted from addyosmani/agent-skills `security-and-hardening` (MIT), cut to what this repo does not already enforce. Project rules override these wherever they conflict.

## Already owned elsewhere (do not restate)
- **Vendor webhooks, retries, idempotency keys, secrets and PII in logs:** the repo's `INTEGRATIONS_GUIDE.md` and `INTEGRATIONS_REVIEW_CHECKLIST.md` (`leo-product-eng-ddd-cqrs-backend` → `references/third-party-integrations.md`). Handler-side idempotency: `references/idempotency.md` in the same skill.
- **Sessions, CSRF, trusted origins, auth rate limits:** `leo-product-eng-better-auth` → `references/better-auth-security.md`.
- **Secrets at runtime:** `leo-product-eng-serverless-backend` → `references/lazy-secret.md`.
- **Plan-time threat lens:** `leo-product-eng-coding-principles` → `references/plan-review-lenses.md`. This skill is the same thinking at code time.
- **Schema parsing at the boundary:** `leo-product-eng-zod-schema-rules`.

## Threat model before the code
Read `references/threat-and-ownership.md` when a change adds an endpoint, handler, listener, import or any path that takes data you did not produce.
- **Name the trust boundaries and the assets first.** If you cannot name where untrusted data enters, you are not ready to secure it. Most breaches start in design, not in a missing check.
- **Run STRIDE once per boundary** (spoofing, tampering, repudiation, disclosure, denial of service, elevation), one line each, using the table in the reference.
- **Write the abuse case next to the use case and make it the first test.** "How would I misuse this?" becomes a failing test before the implementation.

## Authorization is on the resource, not the route
- **A permission middleware proves who the caller is and what role they hold. It does not prove the record they asked for is theirs.** Every handler that loads a record by an id from the request checks that it belongs to the caller (or that the caller's role covers it), after loading it and before returning or changing it.
- **Take the owner from the session, never from the request body or path.** A client-supplied user or account id is input, not identity.
- **A miss and a forbidden look the same to the caller** (same status, same body), so ids cannot be probed.
- **Every ownership check has a denied test:** a second user's id returns the not-found or forbidden shape and changes nothing.
- **A list or query is scoped by the owner in the key condition or query, not filtered after the read.** Fetch-all-then-filter leaks through counts, errors and timing, and costs the whole read.
- **A new read model or composed view repeats the check;** a module that exposes data to another module states who may read it.

## Three tiers
- **Always:** validate input at the boundary with a schema and reject, never coerce; use the parsed value downstream; generic error bodies with detail in the log; strip internal fields (hashes, tokens, internal ids) before any response; set security headers and an explicit CORS origin list.
- **Ask first:** a new authentication flow or change to auth logic; a new category of stored personal or payment data; a new vendor that receives personal data; CORS or rate-limit changes; a new role or permission; a file upload handler.
- **Never:** trust client-side validation as a boundary; return a stack trace or an internal message; put personal data in a log line, an error context, an analytics property or a trace tag; widen CORS to `*` with credentials; store an auth token where script can read it; commit a secret (a secret that reached a remote is rotated first, history purged second).

## Personal data and headers
Read `references/data-and-headers.md` when a change stores, exports, deletes or sends personal data, or touches headers, CORS or error responses.
- **Classify a field when you add it** (non-personal, personal, sensitive/financial). Data you cannot find you cannot protect or delete.
- **Collect against a stated purpose and keep it out of third parties by default.** Sending personal data to an analytics, email or model vendor is sharing: ask first.
- **Every personal-data store has a retention rule and a working deletion path,** including copies in caches, exports and analytics. How deletion works against an append-only event store is an open product and legal decision: raise it, never invent a policy.

## Dependencies
- **A new dependency is reviewed before install:** maintainer and release age, install scripts, the lockfile diff, and a look for typosquats (a one-character difference from a popular name). Audits only match known advisories.
- **Run the package manager's audit against the committed lockfile before a release;** triage by reachability, never apply forced fixes automatically. Dependabot work: `leo-prodops-triage-dependabot`.

## Model output
Model-generated text is untrusted input: never into a query, shell, path or HTML without validation. Model-output trust boundary and prompt-injection review: `leo-product-eng-reviewer-convention-audit` → `references/risk-categories.md`.

## Review and sign-off
Before ship, `leo-security-pre-launch-sweep` and `leo-security-sign-off` verify these rules independently. The reviewer applies the ownership category in `leo-product-eng-reviewer-convention-audit` → `references/risk-categories.md`; a missing denied test is a finding.
