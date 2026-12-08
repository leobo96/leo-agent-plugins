# Plan completion audit

Distilled from gstack (MIT) `ship/sections/plan-completion.md`; a rewrite, not a copy. Use before sign-off when a plan, PRD or tracker issue exists: did the diff deliver each item?

## Bind the plan
Use the plan in the conversation, then a `Plan:` line in the PR body, then a search of candidate files (never pick one silently). No plan: say so and skip; do not invent one. An unreadable plan file is an audit error, not "no plan".

## Extract actionable items (cap 50)
Checkboxes, numbered steps under implementation headings, imperative statements ("add X to Y"), file-level specs ("new file: path"), required tests, data model changes. Ignore prose, rationale and execution-only checks (route those to verification, not implementation audit).

## Verification mode per item
- **Diff-verifiable:** a change in this repo would show in the diff.
- **Cross-repo:** names a file in a sibling repo; the diff cannot prove it. If the repo is reachable on disk, check the path exists: found is DONE (cite it), missing is NOT DONE.
- **External state:** DNS, vendor dashboards, env vars, OAuth allowlists, SaaS config. Unverifiable: name the system and the exact manual check.
- **Content shape:** the file must follow a convention. In this repo, diff-verifiable; elsewhere run the repo's validator script when one exists, else unverifiable.
- **Concrete path rule:** an item naming a concrete filesystem path is DONE or NOT DONE from a real existence check, never unverifiable.

## Classify
- **DONE:** clear evidence, with the file cited. A file being touched is not enough; the described functionality must be present.
- **PARTIAL:** some work exists but is incomplete (model without controller).
- **NOT DONE:** verification ran and found negative evidence.
- **CHANGED:** a different approach reaches the same goal; note the difference. Be generous here.
- **UNVERIFIABLE:** the diff cannot prove it. Better to surface five manual checks than to mark them DONE silently.
- **Honesty rule:** code that handles a deliverable is not the deliverable (shipping an extraction library is not shipping the file).
- Never classify as "deferred": only the user records a deferral.

## Output
Grouped lists (implementation, tests, migrations, cross-repo or external) with one line per item, then `COMPLETION: n/N DONE, p PARTIAL, x NOT DONE, c CHANGED, u UNVERIFIABLE`. A NOT DONE or PARTIAL item blocks sign-off until fixed, deferred by the user, or ticketed.
