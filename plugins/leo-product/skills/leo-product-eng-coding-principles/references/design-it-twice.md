# Design it twice (new module, service or boundary)

Distilled from gstack (MIT) `plan-eng-review`, itself derived from pstack's architect skill (Lauren Tan, MIT); a rewrite, not a copy.

Run only when a plan introduces a new module, service, package or public surface other code calls; otherwise say so in one line.

## Second shape
A plan with one design took the first shape that compiled in the author's head. Require a structurally different second shape (another owner for the state, another split of responsibilities, another place for the boundary); a point fix inside the first shape is not one. If none exists, sketch one in five lines (types and signatures, bodies unimplemented) and record it. Compare on interface depth: prefer the shape that hides more behavior behind a smaller public surface. A deep module is not a deep call chain: a chain scatters understanding across layers.

## Eight red flags
Assume the next contributor is an agent that sees only the files it opened, copies the nearest example and takes the shortest path that compiles. Prefer the design where a change that looks right from one file is right for the whole repo. A flag is a finding with a symbol and a reason to revise.
1. **Shallow module:** a large interface over little hidden complexity.
2. **Information leakage:** one decision (representation, policy, wire or storage detail) lives in more than one module; parse external data into domain types at the boundary.
3. **Temporal decomposition:** modules split by execution order instead of the knowledge they own.
4. **Pass-through method:** forwards the same arguments with the same shape.
5. **Split ownership:** two modules write or copy the same state; one owner per piece of state.
6. **Two ways to do one task:** keep one, move callers, delete the rest in the same change.
7. **Importable internals:** make an outside import fail the build.
8. **Hand-synced list:** the same items in two places; derive one or fail the build when they disagree.

## Scope challenge (before the sections)
- What already solves each sub-problem (helpers, libraries, callers)? Cite them.
- What is the minimum change that reaches the goal? Flag deferrable work.
- Complexity count: files touched plus new classes or services. At 8+ files or 2+ new classes, stop and ask for a smaller arrangement that keeps the same feature list before continuing.
- Search before building: for each new pattern or infra component, check the codebase and the framework for a built-in.
