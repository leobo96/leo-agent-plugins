# Rubric and classes (the one copy)

Decided with the product owner: never re-decide. `corpus-mode.md`, `read-pass-brief.md` and `classifier-brief.md` point here; a subagent reads this file before scoring or classifying.

## Rubric (0-2 each, 10 max)
- **C1 visible outcome:** asserts what the user sees. A URL scores 2 only when the destination is the claim. A request spy needs a visible outcome beside it.
- **C2 one real behavior:** one claim per test; the title states exactly that claim.
- **C3 hermetic:** every external call is mocked; no real clock or network.
- **C4 deterministic:** no `.first()/.last()/.nth()` without a source-checked comment, no `toPass` or poll, no regex or retyped names, no CSS where a role fits, no bare or unexplained timeout.
- **C5 right level:** the claim is not better tested by unit or component tests; geometry and layout belong in `cosmetic`.

**Calibration (write it into every scorer brief):**
- A timeout that is a named constant from the shared timeouts module is explained and costs no C4 point; a bare number, or one with no stated why, costs. A local constant with a why-comment costs nothing.
- A positional pick with a source-checked comment costs nothing.
- A loop that builds tests is one row per generated title when the items are literal; otherwise one template row written exactly as in the code (for example `${name} opens`).
- The scorer's row count must equal the spec's `test()` count (count every `test(` and every loop once).
- Tracking specs score on the event contract (exact name and properties, after a flush), not on a visible result.

## Classes
- **core:** the main happy path of ONE user goal, the single test whose failure means the goal is broken for a real user. A goal is a spec name and has exactly ONE core test across the whole repo (`leo-qa-test-architecture-rules`). For a `.t0` / `@critical` spec it is the test carrying the critical claim. Parts split off a critical test do not stay core automatically: classify each on its merits. Never propose a core test for a goal that already has one (check by spec name).
- **extra (the default when unsure):** validation, error and empty states, navigation, keyboard, URL state, display preferences, secondary parts of a goal, one claim of a split.
- **cosmetic:** layout, geometry, computed style, paint, skeleton timing, DOM position, and markup checks waiting for visual regression. Component-level claims also wait here when no component test may be written.
- **analytics:** events and vendor calls leaving the app (one folder).
- **unit:** the whole claim is pure logic, a payload or a count that a vitest test can assert once the logic is extracted.
- **component:** the whole claim is one component's attribute, label, field state or DOM count.
- **harness:** tests of the test harness itself (for example the unmocked-request reporter).

An attribute that IS the user-visible outcome (a link's destination) is never demoted to cosmetic, unit or component.
