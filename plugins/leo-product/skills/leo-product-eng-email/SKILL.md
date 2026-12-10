---
name: leo-product-eng-email
description: Use when building email features in code - React email templates, sending and receiving with Resend, webhooks, retries and idempotency, deliverability and sender authentication.
---

# Email engineering

Look up the current docs with Context7 before writing code: `resend` (send, batch, inbound, webhooks) and `react-email` (templates, components, styling, i18n). Do not rely on memory for their APIs.

Rules that hold whatever the docs say:
- Sending is idempotent: pass an idempotency key, retry only transient failures, and never retry a bounce or complaint.
- Handle webhook events (delivered, bounced, complained) and stop sending to addresses that bounced or complained.
- Verify SPF, DKIM and DMARC for the sending domain before launch.
- Render and send from separate functions so templates stay testable.

Content, copy and compliance choices live in `leo-product-pm-email-practices`.
