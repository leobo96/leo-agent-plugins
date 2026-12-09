---
name: leo-product-design-user-journey-flow-design
description: Use when asked to leo-design an interaction flow (user journey with states, transitions and edge cases) before any implementation. Outputs a flow spec that leo-product:leo-product-eng-app-routing-rules can build from.
---

# Interaction flow leo-design

Produce an **interaction flow spec** — the states, transitions and edge cases of a user journey — that `leo-product:leo-product-eng-app-routing-rules` (navigation) and the `tech-lead` dependency:leo-product-eng-coder-spec-driven` (behavior) can implement.

## Output shape

Deliver a flow document with these sections:

1. **Trigger** — what starts the flow.
2. **States** — each named state and what the user sees in it.
3. **Transitions** — each state change, what causes it, and where it goes.
4. **Edge cases** — network error, invalid input, timeout, user abandons mid-flow.
5. **Completion** — what "done" looks like and where the user lands.
6. **Accessibility** — focus management through state changes, screen-reader announcements.

## Consent boundary

This skill writes flow specifications only. It never edits application code. If the user wants the flow turned into routes, hand it to `leo-product:leo-product-eng-app-routing-rules`. Never do both in the same turn unless the user asks.

## References

- `references/interaction-flow-template.md` — the fill-in template
- `references/onboarding.md` — first-run, setup and feature-discovery flows that reach first value
