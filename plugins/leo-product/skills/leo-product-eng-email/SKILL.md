---
name: leo-product-eng-email
description: Use when building email features in code - templates, sending and receiving through the repo's email provider, webhooks, retries and idempotency, suppression, deliverability and sender authentication.
---

# Email engineering

Read the repo's email provider and template library from its dependency file, then look up their current docs with the `library-docs` dependency before writing code. Do not rely on memory for their APIs.

Rules that hold whichever provider it is:

**Sending**
- Put a send behind one function or port. Render the template in a separate pure function, so templates are testable without sending (render to HTML and a plain-text part).
- Send from a queue or background job, never inline in a request that must stay fast.
- Pass an idempotency key (the event or entity id, not a random value) so a retry never sends twice.
- Retry transient failures only (network, 429, 5xx) with backoff and a cap. Never retry a bounce, a complaint or a validation error.
- Check the suppression list before every send; transactional and marketing mail share bounce and complaint suppression.
- Keep secrets in the environment; never log recipient addresses, message bodies, codes or links with tokens.
- Links are HTTPS; reset and verification tokens are single-use, short-lived and stored hashed.

**Events and webhooks**
- Verify the provider's signature on the raw body before parsing, and reject stale timestamps.
- Acknowledge fast and process in a job; make handlers idempotent (events repeat and arrive out of order), keyed on the event id.
- Delivered, bounced and complained events update state; hard bounces and complaints add to the suppression list at once, soft bounces after three.

**Deliverability**
- Verify SPF, DKIM and DMARC for the sending domain before launch, and use separate subdomains for transactional and marketing mail.
- Bulk marketing mail carries `List-Unsubscribe` and one-click `List-Unsubscribe-Post` headers, and the endpoint accepts a POST and returns 200 or 202.
- Watch bounce rate (under 2%) and complaint rate (under 0.05%); alert above them.

**Testing**
- Test render functions with snapshots or assertions on the HTML and the text part; test the send path with a fake provider; test webhook handlers with signed fixtures, including a repeated and a late event.
- Never send to real addresses from tests or non-production stages; route them to a sandbox address or a capture inbox.

What to send, copy and compliance live in `leo-product-pm-email-practices`.
