# Launch checklist

Run before the promotion PR that first takes a journey feature to customers, and again on the release environment right after the deploy. One line per check: PASS, FAIL or NOT CHECKED, with evidence. NOT CHECKED is a finding.

## 1. Entry points
- Every entry point the spec names is reachable on the release environment by clicking from where the customer is, never by typing the URL.
- A decision to have no in-app entry is written in the spec with the channel that carries the traffic and the number expected from it.
- The offer, the purchase list and the recipient page are reachable by every persona the offer is open to. Widening an offer re-opens the matrix.

## 2. Emails, in an inbox
- Every transactional and reminder template is sent on a stage to a real inbox and opened in one phone and one desktop client. Unit tests on the template are not this check.
- Every link lands where the button label says: a spec on a mail catcher clicks each one; none means `NO AUTOMATED TEST`.
- Every sentence is true for every persona who can receive it (a line about "a long-time customer" is false for a first-time buyer). A false sentence in approved copy is flagged to its owner and blocks the launch.
- Subject, preheader, sender and sign-off follow the email rules in the `Design system doc` key. The first action is visible without scrolling on a phone.

## 3. Scheduled sends and reminders
- Every send the spec promises is wired, not only written. For each: the trigger, the audience query, the idempotency key per variant, and one observed delivery on a stage.
- A persona who stops at each step gets a reminder that links to the step they stopped at.
- A kill switch and a monitor exist for every automatic send.

## 4. Tracking, privacy and identity
- Apply the `coding-standards` module (security-rules) (personal data, headers, integrations) and the `Tracking guidelines` key to the whole feature, not to one diff.
- Every event of the plan has a spec or a seen arrival on the non-production `Analytics projects` entry. Events with neither are listed by name as `NO AUTOMATED TEST`.
- The funnel can be counted from entry to the business goal with one stable id.

## 5. Dates and time zones
- Every date a customer reads comes from one constant, never typed into a sentence. Grep the message files for day and month names.
- Each deadline has a spec at its boundary in the customer's time zone (last minute open, first minute closed) with a frozen clock; none means `NO AUTOMATED TEST`.
- No sentence goes stale on a known date ("from 1 December").

## 6. The sales surface
- The page shows the thing being sold (the repo's product illustration or cover), not only text and ticks, and the reference picks are recorded in the `UI decisions folder`.
- The value for each side is stated with its number where the persona decides.
- Copy went through the owner of the `Domains` key's copy area, or the user when none is named. A message file that calls itself a placeholder is a FAIL.

## 7. After the deploy
- One real walk of the cheapest row on the release environment, without buying when buying costs money.
- Read the entry event on the production `Analytics projects` entry after 24 hours. Zero external visits with normal app traffic means the entry is broken: report it that day.
