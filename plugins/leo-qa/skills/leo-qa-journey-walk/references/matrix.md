# The journey matrix

Why this exists: a feature built as many PRs passes every per-PR gate and still has no stage that walks it end to end. Specs run as one mocked user, captures show mocked data, and the review reads a diff.
The result is found by the product owner after launch: a buyer who is not a subscriber lands on the wrong page after paying, a friend types again what the giver already typed, the same button is pressed twice.

## 1. Rows: persona × entry point
- **Personas are declared by the spec, per feature.** There is no fixed list and no repo key: each feature names the people in play for it, under a `Personas` heading next to the matrix. First check the spec declares them; a spec that does not goes back to planning before any walk.
- Every declared persona needs proof: at least one walked row, and the specs that run as it. A declared persona with neither is reported first.
- Read the route guards and entitlement checks the feature crosses and add a persona for every branch they take. Two personas that take the same branch everywhere share a row, and the row says so.
- **Entry points** are every way in that exists at launch: each email link, each in-app link, the website CTA, a link pasted in a chat app, a typed URL. An entry point that only staff can reach is not an entry point.
- A feature with two sides (buyer and recipient, inviter and invitee) has a matrix per side.

## 2. Columns
| Column | Content |
|---|---|
| Persona | who, and how the session was obtained (test account, alias) |
| Entry | the link or place the walk starts from |
| Steps | pages and emails in order, with the count of screens and of fields typed |
| Expected end | the state the spec promises: page, message, email received |
| Seen | what happened, in one line |
| Result | `ok`, `confused`, `broken`, `not walked` (with the reason and what is needed to walk it) |
| Capture | path or link, 390 first |

## 3. What every walk includes
- Each hop out of the app and back: payment page, OAuth, the email with a code, the email with a link. The return is where personas diverge.
- A reload in the middle, a second device or a private window, and the same link opened twice.
- The wrong account: already signed in as someone else, and the owner opening their own link.
- Stop halfway and come back hours later from the original link.
- The link as real clients deliver it: upper case, a trailing dot or bracket, tracking parameters added.
- Each refusal the backend can give: the message says why and what to do next, and the page re-reads its state.
- What the other side is told: when a recipient cannot use it, the giver learns it.

## 4. How to walk
- A deployed stage (the `Environments` key), a real session per persona, the payment provider in test mode. One browser, one reused page.
- Never touch delivered customer data, and never buy on production. List the test accounts created so they can be deleted.
- When a row cannot be walked (no session, no inbox, no test payment), write `not walked`, the reason, and the one thing that unblocks it. Ask for it once.
- Count before and after: screens, fields typed, pages that lose the context of the journey. The count goes in the report.

## 5. Report
The matrix, then the broken and confused rows ranked by how many personas they hit, each with file and line when known. Then `not walked`. Then what works and must not change.
