# Engineering plan review lenses

Distilled from gstack (MIT) `plan-ceo-review` and `plan-eng-review` sections; a rewrite, not a copy. Use after the scope challenge and architecture shape (`design-it-twice.md`), to review a backend or full-stack plan before code. Each lens produces findings, not a narrative.

## Error and rescue map (catches silent failures)
For every new method or codepath that can fail, list: what can go wrong, the exception class, whether it is rescued, the rescue action, and what the user sees.
```
CODEPATH            | WHAT CAN GO WRONG   | EXCEPTION
ExampleService.call | API timeout         | TimeoutError
EXCEPTION     | RESCUED? | ACTION               | USER SEES
TimeoutError  | yes      | retry 2x, then raise | temporary outage
JSONParseError| NO (gap) | none                 | 500  <- bad
```
- A catch-all (`catch (e)`, `except Exception`) is a smell: name the specific errors.
- Generic-only logging is not enough: log what was attempted, with which arguments, for which user or request.
- Every rescued error must retry with backoff, degrade with a visible message, or re-raise with added context. Swallow-and-continue is almost never right.

## Security and threat model
Concrete harms only (public exposure, unauthorized sends, secret leaks, authz or injection, data loss, destructive actions), no vague "policy not confirmed" holds. Check attack surface (endpoints, params, files, jobs), input validation (null, empty, wrong type, oversized, unicode, HTML), authorization (role scoping, IDOR), secrets (env only, rotatable), dependencies, data classification (PII, payment, credentials), injection (SQL, command, template, LLM prompt), audit logging. Each finding: threat, likelihood, impact, whether the plan mitigates it.

## Data flow and async ordering
Diagram each new data flow with the happy path and the nil, empty and error shadow paths. For flows sharing mutable state: state the invariant and its caller and time boundary; draw a schedule with one column per operation and one for shared state; exercise both completion orders of each pair of overlapping awaits that can affect the invariant (pause at the await, let the competitor finish, resume); compare the result to the invariant; name the mechanism that prevents the bad schedule; specify a regression test with controlled pause and release points (pairs, not all permutations). For every new user-visible interaction: double-click, navigate away mid-action, stale data, slow network, zero results, 10,000 results, maximum-length input.

## Performance
N+1 and missing preload; maximum size of every new data structure in production; an index for every new query; caching for expensive or external calls; background job worst-case payload, runtime and retry; top 3 slowest new paths with estimated p99; connection pool pressure (database, cache, HTTP).

## Observability and debuggability
Structured log at entry, exit and each significant branch; one metric that says it works and one that says it broke; trace ids across services and jobs; new alerts; day-one dashboard panels; can a bug reported 3 weeks after ship be reconstructed from logs alone; admin tooling for new operational tasks; a runbook line per new failure mode.

## Deployment and rollout
Migration backward compatible and zero-downtime (table locks); feature flag where useful; rollout order (migrate first, deploy second); explicit rollback steps; the window where old and new code run together (what breaks); staging parity; post-deploy checks for the first 5 minutes and first hour; smoke tests.

## Long-term trajectory
Debt introduced (code, operational, testing, documentation); path dependency; knowledge concentration (can a new engineer follow it); **reversibility rated 1-5** (1 = one-way door, 5 = easily reversed); ecosystem fit with the repo's conventions; the 1-year question: is this obvious to a new engineer in 12 months.

## Anti-skip
Run every lens on every plan, including strategy and spec docs. A skipped lens is a gap you hide from yourself.
