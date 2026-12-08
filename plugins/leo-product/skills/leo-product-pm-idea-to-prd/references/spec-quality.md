# Spec quality standards

Distilled from gstack (MIT) `spec`; a rewrite, not a copy. Use when turning vague intent into a PRD or tracker issue an implementer can execute without design decisions.

Process: understand the why, then scope and boundaries, then read the code before technical questions, then draft review, then a quality gate before filing. One question at a time.

## What a good spec contains
1. **Why it matters:** who cares and why, from the user, product and engineering sides.
2. **Verified current state:** behavior you checked, with repo paths and a symbol or section (bare line numbers drift) and a verification date.
3. **Landscape table** when the change touches one member of a family (one worker, one endpoint): what is correct, what needs work, how they compare.
4. **Quantified impact:** numbers, not adjectives ("47 files across 12 directories", "~500ms to ~50ms"). With no numbers, say how to get them.
5. **Prioritized recommendations:** Critical/High/Medium/Low, one-sentence rationale per tier and why this order.
6. **Do not touch:** for audits and refactors, state what is correct and must not change.
7. **Dependency graph** for multi-part work, with the ordering rationale.
8. **Real shapes:** actual schema, interfaces, request and response, close enough that the implementer makes zero design decisions.
9. **File table:** file and change.
10. **Testable acceptance criteria:** numbered, pass or fail, no subjective language ("returns 410 for all 4 roles" yes; "edge cases are handled" no).
11. **Testing pyramid:** what to test at unit, integration and e2e, with counts.
12. **Root cause** for bugs: why it exists before the fix.
13. **Effort per component**, not only a total.
14. **Rollback** for anything touching data, infrastructure or shared state, even "revert the PR".
15. **Out of scope (deferred):** what was considered and left for later, so it is not rebuilt by accident. A change after ship is a delta: what is added, changed or removed against the shipped spec, not a rewritten spec.
16. **Measurable success:** turn a vague ask into a number and a way to measure it ("faster" becomes a named metric, a threshold and where it is read).
17. **Boundaries in three tiers:** always do, ask first, never do.
