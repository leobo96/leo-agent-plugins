# Coverage audit of a diff

Distilled from gstack (MIT) `ship/sections/test-coverage.md` and `tests.md`; a rewrite, not a copy. Use before sign-off to check that what the diff changed is actually tested. Layer rules stay in `leo-product-eng-test-architecture-rules`.

## Method
1. **Trace every changed codepath.** Read each changed file in full (not just the hunk). From each entry point (route handler, exported function, event listener, component render) follow the data through every branch: where it comes from, what transforms it, where it goes, what can go wrong (null, empty, invalid, throws).
2. **Map user flows and error states:** the full journey ("click Pay, form validates, API call, success or failure screen"), unexpected actions, every error the code handles and what the user sees, empty, zero and boundary states (no results, 10,000 results, one character, maximum length).
3. **Check each branch against existing tests.** Draw the tree per changed file: one row per branch, marked tested or gap, with the concrete tested input on the covered rows. A diagram or a test count is not executed proof.
4. **Fill gaps** with tests that pass the authoring gate (`leo-qa-test-suite-audit` → `test-authoring-gate.md`); when one existing test or table covers the boundary, extend it.

## Which test type
- **Headless e2e:** multi-service API, webhook, queue or worker flows where mocking hides real failures; auth, payment or destructive contracts with an observable external guarantee (at-most-once debit, no send without consent). Drive against contract-backed local fakes (`digital-twins.md`).
- **Browser e2e:** multi-step UI flows where rendering, DOM interaction or navigation is the contract.
- **LLM eval:** a changed prompt, system instruction or tool definition on a critical call.
- **Fast unit or invariant tests:** parsers, pure functions, auth and privacy guards, state machines, races, storage invariants, single-function edge cases. Never white-box mock choreography asserting private call counts.

## Regression iron rule
A regression is existing behavior the diff modifies, with no existing test on that path, or a new failure mode for existing callers. A regression test is written immediately, without asking; when unsure, write it. **Red first:** run the new test against the pre-fix code and see it fail on its own assertion (not a bad fixture, import or service) before any repair. A test that also fails on the base for a collection or import error is "base control unavailable", not invalid. Keep a valid red regression; never accept a buggy-output golden.

## Failure ownership triage (when the suite is red)
1. Get the files changed on the branch.
2. **In-branch** if the failing test file changed, its output references changed code, or you can trace it to the diff. **Likely pre-existing** only when neither the test nor the code it tests changed and nothing in the diff explains it. When ambiguous, in-branch: it is safer to stop the author than to ship a broken test.
3. In-branch failures stop the sign-off; the author fixes them.
4. Pre-existing failures: list each with `file:line` and a one-line error. Options: fix now (recommended while the context is fresh), file a tracker issue assigned to the author via blame, or skip knowingly. Never silently ship over them.
5. A lane passes on its runner summary line, not on exit 0 alone.
