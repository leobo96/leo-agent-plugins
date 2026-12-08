# Motion thesis

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy.

Use before adding motion to a surface: decide whether it earns any. Decoration without purpose is animation debt. Details of techniques: `references/animation-*.md`; runtime: `leo-product-eng-frontend-craft-rules`.

- **Find the job:** motion only where it acknowledges an action, makes a state change or spatial relationship legible, keeps continuity through navigation or layout change, directs attention at a meaningful moment, or embodies the world. Do not animate static areas because they exist.
- **Write the thesis:** the one focal moment (if any), continuity needs, feedback needs, and the budget for expensive effects. A generic fade-and-rise, hover lift, parallax or scroll reveal is not a thesis.
- **Choose material by meaning:** shared-element or FLIP for relationship, bounded blur or shadow for focus and depth, masks and clip paths for reveal, color or shader for energy, the smallest change for feedback. One strong material idea beats stacked techniques.
- **Persuade and Experience:** one rehearsed focal sequence beats repeated section reveals. **Operate and Read:** feedback and continuity only, no page-load choreography.
- **Timing:** 100-150 ms feedback, 150-300 ms routine state, 300-500 ms layout or overlay, 500-800 ms an authored entrance; exit faster than entrance; decelerate (`cubic-bezier(0.16, 1, 0.3, 1)`), no bounce by reflex; cap sibling stagger and never stagger every scrolled section.
- **Verify:** removing an animation loses meaning or authored character, not just decoration; interruption and repeat use behave; expensive effects stay smooth on the target device.
