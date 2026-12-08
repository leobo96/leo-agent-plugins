# Scope challenge for a plan or PRD

Distilled from gstack (MIT) `plan-eng-review` and `plan-ceo-review`; a rewrite, not a copy. A product-side check before judging a plan; the architecture side (design it twice) lives in `leo-product-eng-coding-principles`.

1. **Premise:** is this the right problem? State the premise as a sentence that can be false and check it against something observable (data, a user session), not the request text.
2. **What exists:** what already solves each sub-problem (features, helpers, vendor tools)? Cite it.
3. **Minimum change:** what is the smallest scope that reaches the goal? Flag deferrable work and scope creep; ask each cut separately.
4. **Complexity count:** surfaces touched plus new services. Past a threshold (about 8 files or 2 new services), stop and ask for a smaller arrangement that keeps the same feature list.
5. **Modes** (state which one you are in): expand (find the stronger product), selective expand (hold scope, cherry-pick expansions), hold (maximum rigor on the current scope), reduce (strip to essentials).
6. **Alternatives:** at least two structurally different approaches with a recommendation and the evidence that would change it.
7. **Output:** accepted, deferred and rejected scope as three lists; deferrals go to the tracker, not a ledger.
