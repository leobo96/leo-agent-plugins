# Email types, consent and the law

## Transactional or marketing
- **Transactional:** the user started it, expects it, or needs it to finish something (the paper-receipt test: invoices, confirmations, resets, security notices). No promotion in it. It may go out without marketing consent.
- **Marketing:** everything else (newsletters, offers, announcements, abandoned cart, education). It needs consent and an unsubscribe.
- **Never mix them.** A newsletter carrying an order update, or a receipt carrying an offer, makes the whole email marketing in law and hurts deliverability. Send two emails.
- **Separate sending subdomains** for the two (for example one for transactional, one for marketing): independent reputation, so a marketing complaint spike never blocks a password reset.

## Consent (marketing)
- **Explicit, informed and specific:** an unchecked box or a subscribe button, naming what is sent, how often and by whom. Pre-checked boxes, assumed consent from a purchase and bought lists do not count.
- **Double opt-in** is the default: confirm by link, add to the list only after the click. It proves the address works and the intent is real (required in some countries, such as Germany).
- **Keep a consent record:** address, time, method, source form or page, and what was agreed to. Keep it as long as the law says (CASL: three years after expiry).

## Unsubscribe
- In every marketing email, prominent, one click, free, no login, confirmed on screen.
- Honor it at once (GDPR) and never later than 10 business days (CAN-SPAM, CASL); keep the link working 30 days (US) or 60 days (Canada) after sending.
- Bulk marketing mail carries the `List-Unsubscribe` and `List-Unsubscribe-Post: List-Unsubscribe=One-Click` headers; mailbox providers filter bulk mail without them.
- A preference center (frequency, topics) lowers unsubscribes but never replaces "unsubscribe from all". Offer both.
- Unsubscribing from marketing never stops transactional mail.

## Law by region
| Law | Where | Consent model | Must have |
|---|---|---|---|
| CAN-SPAM | US | opt-out | true headers, honest subject, physical address, working opt-out |
| GDPR (+ UK PECR) | EU, UK | explicit opt-in | recorded consent, withdrawal as easy as giving it, access and deletion rights, a privacy policy |
| CASL | Canada | express, or implied for a recent business relationship or inquiry | sender identity, unsubscribe, consent records |
| Spam Act, LGPD | Australia, Brazil | consent, unsubscribe honored in days | like GDPR in practice |

Transactional mail rests on the contract or a legitimate interest and must stay factual.

## Data
Keep only what is needed and for as long as needed: delivery logs about 90 days, message bodies about 30, bounce and complaint events and consent records for the legal period, the suppression list for good. Honor deletion requests promptly, and say in the privacy policy what is collected, why, who gets it and how to reach you.
