# Shared-code extraction rubric

Distilled from gstack (MIT) `review/sections/shared-code-reuse.md`; a rewrite, not a copy.

Zero proposals is a valid result; prefer a compatible existing helper.

1. **Prove the callers.** At least one verified authored location changed in this diff and at least two actual first-party source locations needing the shared behavior, each with function and line. Similar names or formatting do not establish equivalent behavior. Generated and third-party copies never count; follow generated copies back to their authored source. Only a plan review may use proposed callers, labeled as assumptions.
2. **Reuse before extracting.** Inspect existing libraries and helpers first. Compare behavior, inputs, outputs, error handling, side effects, security needs, dependencies and runtime boundaries. Preserve differences callers need; do not bridge languages or isolated deployments without a practical shared contract.
3. **Keep the helper small.** Name destination and contract, callers to migrate and the smallest adoption sequence. Avoid option-heavy helpers and coupling unrelated components. Specify shared-contract and caller-integration tests and the blast radius of a shared failure.
4. **Account for the whole change.** Name removed blocks and replacements. Show implementation lines removed, added and saved, then totals including tests. Savings = removed minus added; count moved code on both sides; exclude generated and vendor lines; use ranges when uncertain; never count overlapping removals twice.
5. **Rank.** Favor reliability gains and net savings, then low adoption and testing risk. Reject similarities with incompatible contracts and abstractions whose benefit does not justify them.
