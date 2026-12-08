# Test authoring gate and low-value tests

Distilled from gstack (MIT) `review/specialists/testing.md` and `test-audit`; a rewrite, not a copy. Applies to new tests in a diff and to a whole-repo sweep.

## Authoring gate for a new or changed test
It passes only when all four answers exist (a `Value:` header comment is a good home):
- `protects`: the behavior or contract it guards.
- `fails_when`: the concrete change that turns it red.
- `why_new`: why no existing test covers it (extend a table or fixture instead when one does).
- `seam`: the owning boundary it exercises; prefer the real boundary over a mock of your own module.
Optional `no_claim`: what green does not prove, and which fixtures or mocks stand in for what.

## Low-value signals (leads, not verdicts)
- No assertion at all; near-duplicate files.
- Reads source files and greps their text, or asserts an export list (implementation-coupled).
- Tests a private helper's call order or debug logs.
A source grep may be the declared contract; read before judging.

## Verdicts
`retire`, `rewrite` at the owning boundary, `extend` into an existing table or fixture, `retain` (name the contract it independently guards). Findings are informational, never auto-delete. A **retirement card** is complete only with: the test, what it detects, non-test callers, the search command used, the stronger proof, git history (`git log --follow`) explaining why it exists, what retiring unlocks, and the validation run. An incomplete card means not ready.

## Flake fixes
A fix that touches only the test (timeout, retry, looser assertion, skip) must state P(fail given regression) before and after from a forced probe. Reproduce the race first; replace a bound or retry with an injected clock, a synchronization barrier or a deterministic poll. When product code signals completion before its work settles, fix the product code.

## Report-only default
Discovery and the report change nothing; edit only a batch the user approved; one owner batch per PR; never edit while a test runner runs in the checkout.
