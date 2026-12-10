> Vendored from the `email-best-practices` third-party skill ([resend/email-best-practices](https://github.com/resend/email-best-practices), no licence file, MIT per its SKILL.md frontmatter); upstream author and license apply.

# Email Best Practices

Guidance for building deliverable, compliant, user-friendly emails.

## Architecture Overview

```
[User] → [Email Form] → [Validation] → [Double Opt-In]
                                              ↓
                                    [Consent Recorded]
                                              ↓
[Suppression Check] ←──────────────[Ready to Send]
        ↓
[Idempotent Send + Retry] ──────→ [Email API]
                                       ↓
                              [Webhook Events]
                                       ↓
              ┌────────┬────────┬─────────────┐
              ↓        ↓        ↓             ↓
         Delivered  Bounced  Complained  Opened/Clicked
                       ↓        ↓
              [Suppression List Updated]
                       ↓
              [List Hygiene Jobs]
```

## Quick Reference

| Need to... | See |
|------------|-----|
| Set up SPF/DKIM/DMARC, fix spam issues | [Deliverability](./resources/deliverability.md) |
| Build password reset, OTP, confirmations | [Transactional Emails](./resources/transactional-emails.md) |
| Plan which emails your app needs | [Transactional Email Catalog](./resources/transactional-email-catalog.md) |
| Build newsletter signup, validate emails | [Email Capture](./resources/email-capture.md) |
| Send newsletters, promotions | [Marketing Emails](./resources/marketing-emails.md) |
| Ensure CAN-SPAM/GDPR/CASL compliance | [Compliance](./resources/compliance.md) |
| Decide transactional vs marketing | [Email Types](./resources/email-types.md) |
| Handle retries, idempotency, errors | [Sending Reliability](./resources/sending-reliability.md) |
| Process delivery events, set up webhooks | [Webhooks & Events](./resources/webhooks-events.md) |
| Manage bounces, complaints, suppression | [List Management](./resources/list-management.md) |

## Start Here

- **New app:** [Catalog](./resources/transactional-email-catalog.md), then [Deliverability](./resources/deliverability.md) (DNS authentication) before the first send.
- **Spam issues:** [Deliverability](./resources/deliverability.md) first; Gmail/Yahoo reject unauthenticated email.
- **Marketing:** [Email Capture](./resources/email-capture.md) → [Compliance](./resources/compliance.md) → [Marketing Emails](./resources/marketing-emails.md).
- **Production sending:** [Sending Reliability](./resources/sending-reliability.md) → [Webhooks & Events](./resources/webhooks-events.md) → [List Management](./resources/list-management.md).
