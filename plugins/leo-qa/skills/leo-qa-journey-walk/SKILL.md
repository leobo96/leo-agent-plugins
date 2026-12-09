---
name: leo-qa-journey-walk
description: Use when a feature with a purchase, redeem, sign-up, invite or transactional email is planned, finished or about to be promoted; walks every persona from each entry point to its end state on a deployed stage. Report-only.
---
The unit is the feature as a person meets it, never the diff. Run by the session that has the browser. Report-only: findings go back to the owning role. The UI-quality sweep is the `launch-readiness` dependency; this skill walks people through the feature.
- A journey feature has any of: money, a redeem or invite link, sign-up or login on the way, an email the user acts on, a step outside the app (payment page, OAuth, inbox). Splitting it into small issues never waives this skill. A later fix that changes no persona, entry or end state walks nothing: a tier S change owes one capture per persona it reaches, tier M the rows that pass through the screens or emails it changes.
- The spec declares the personas in play for this feature, and the matrix has one row per declared persona and entry point with the end state it must reach. No fixed list exists: a spec with none goes back to planning. Read `references/matrix.md` first.
- When the planned work is complete, walk every row on a deployed stage (the `Environments` key) with a real session of that persona. A mocked page, a story or a spec fixture is not a walk.
- Mechanical cases (link robustness, wrong account, refusals, hops out and back, email links, date boundaries) are never walked by hand: look for their spec and report `NO AUTOMATED TEST` when none exists (`references/matrix.md` section 3). A person walks only what a spec cannot judge.
- A row is `ok`, `confused`, `broken` or `not walked` with the reason. Captures at 390, plus 1440 where the layout differs. `Not walked` is never reported as fine.
- Staff and admin sessions prove nothing for customers: walk the least-privileged persona the route allows first, then each persona whose route guard differs.
- Before the promotion that first takes the feature to customers, run `references/launch-checklist.md`: entry points, emails in an inbox, tracking privacy, dates, reminders, the abandoner, the first-day number.
- At tier M or L the PR carries one line, `Personas: <the declared ones>` and `Journey walk: 12 rows, 9 ok, 2 confused, 0 broken, 1 not walked`, with the matrix under them.
- A `broken` row, or a `not walked` row on a payment, sign-up or redeem path, stops the merge (the `merge-decision` dependency). A `confused` row becomes a tracker issue or a design decision.
