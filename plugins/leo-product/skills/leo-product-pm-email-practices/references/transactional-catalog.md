# Transactional catalog

Pick the emails by app type, then write each one with the rules below.

## What each kind of app needs
| App | Core emails |
|---|---|
| Any app with accounts | verification, password reset, welcome, security alert, account-change notice |
| Sign-in by code | one-time code, new-device alert |
| Content or newsletter | subscription confirmation (double opt-in), welcome, preference change |
| Shop or marketplace | order confirmation, shipping and delivery, refund, invoice or receipt |
| Subscription (SaaS) | plan confirmation, renewal notice, payment failed, cancellation, trial ending |
| Finance, health | everything above plus statements and access alerts; keep sensitive data out of the body and link to a signed-in page |
| Community | invitation, mention or reply digest, moderation notice |
| Developer tool | key created or revoked, usage limit, incident notice |

The minimum for a new product: verification, password reset, welcome.

## Per email
- **Verification and reset:** one purpose, one button, an expiry (24 to 48 hours for verification, an hour or less for reset), single-use links, and the line "if you did not ask for this, ignore it or contact us".
- **One-time codes:** the code large, monospace and copyable, its lifetime next to it, never in the subject.
- **Security alert:** what happened, when, from where, and a clear way to lock the account.
- **Welcome:** a single next step, not a feature tour.
- **Order, invoice, renewal:** the identifiers and amounts the user needs to keep, a link to the order or billing page.
- **Payment failed:** say what happens next and by when, link to update the card, a calm tone.

## Writing rules
- **Subject:** specific and with context ("Reset your password for App", "Order 12345 has shipped"), never "Action required".
- **Pre-header:** repeat the key fact in under 90 characters (the expiry, the order).
- **Layout:** purpose and the primary button on the first screen; one column; buttons at least 44 px; body 16 px or more; most opens are on a phone.
- **Sender:** a consistent app name; a real address on the sending subdomain; a monitored reply-to. Not `noreply`: users reply.
- **Links:** HTTPS only, descriptive button text.
- **Failure paths:** an expired link says so and offers a new one; "resend" is allowed after about 60 seconds, with a cap (three an hour) and a visible countdown.
- **Timing:** send within seconds.
