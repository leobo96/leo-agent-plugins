# Capture forms, marketing content and lists

## Capture forms
- Ask for the address alone when that is enough; say what the person will receive and how often next to the button.
- Check syntax, suggest a fix for a likely typo ("gmial.com"), and never reject an unusual but valid address.
- Prove the address with a confirmation email (double opt-in for marketing, verification for accounts). A paid verification service is optional.
- Show a clear success state ("check your inbox") and a path when the email never arrives.
- Protect public forms against bots (rate limit, a honeypot field or a challenge).
- Record consent when the form is submitted (see `types-and-compliance.md`).

## Marketing content
- Clear subjects, about 50 characters or fewer, never misleading; test them.
- Value and one main call to action above the fold, scannable body, footer with sender, address and unsubscribe.
- Segment by behavior, preference, engagement and signup source; personalize only with data the person agreed to share.
- Start with a low frequency, raise it on engagement, let people set it, and watch unsubscribes.
- Test on iOS, Android and dark mode.

## Suppression
Never send to an address on the list, for any email type.
| Reason | Add | Can it come back |
|---|---|---|
| Hard bounce | at once | no |
| Spam complaint | at once | no |
| Soft bounce, three in a row | after the third | after 30 to 90 days |
| Marketing unsubscribe | at once | only if the person opts in again (marketing lists only) |
| Manual request | on request | only if the person asks |

Bounces and complaints suppress across all email types; an unsubscribe suppresses marketing only.

## Hygiene
- Suppress bounces and complaints in real time from provider events.
- Inactive for 45 to 90 days: send one re-engagement email, wait 14 to 30 days, then remove non-responders from marketing lists.
- Keep transactional and marketing lists apart.

## Watch
| Metric | Target | Alarm |
|---|---|---|
| Bounce rate | under 2% | above 2% |
| Complaint rate | under 0.05% | above 0.05% |
| Suppression list growth | steady | a sudden jump |
