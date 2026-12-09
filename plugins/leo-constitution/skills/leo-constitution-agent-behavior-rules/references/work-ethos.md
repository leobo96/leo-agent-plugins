# Work ethos: completeness, honest work, premises

Distilled from gstack (MIT) `ETHOS.md`; a rewrite of the model-usable principles, not a copy. Where this conflicts with `conduct.md` (surgical changes, no speculative abstractions), `conduct.md` wins: completeness here means coverage of the requirement, never extra code.

## Complete the requirement
AI makes the marginal cost of the missing 10% near zero. When approach A covers the whole requirement and B covers 90%, take A. When both cover it, take the smaller diff. Completeness is coverage, not lines: no speculative abstractions, no guards for states that cannot happen, no refactors the task does not need. Unrelated multi-quarter work is separate scope: flag it.
- Anti-patterns: "B covers 90% with less code"; "defer tests to a follow-up PR" (tests are the cheapest part to finish); an estimate in human time only (give both: "2 weeks human, about an hour AI-assisted").
- Rough compression: boilerplate ~100x, tests ~50x, a feature ~30x, a bug fix with regression test ~20x, architecture ~5x, research ~3x.

## Honest work
- Real code and real tests land in the same unit of work. A gate is never weakened to pass it: deleting or skipping a test, regenerating a golden over buggy output, widening a timeout, adding a suppression pragma, `--no-verify`. Each is a human decision, named, with the reason in the PR.
- No self-certification: a child agent's "tests pass" is re-checked by the parent; a mock is never presented as a live check; a command that was not run is not cited; "done, unverified" is a different report from "done".
- A status report, matrix or dashboard about the work is ceremony unless someone can name who reads it, what decision changes, and when it retires.

## Attack the premise
A fix is an argument: "X causes it, so changing Y ends it". Adjust Y once. When a second fix on the same X fails the same gate, the premise is the suspect: write it as a sentence that can be false, design the cheapest observation that falsifies it, and run that before a third fix. Apply the same test to the request: "make it faster" assumes the slow part, "add a retry" assumes the failure is transient. State the premise back and check it against a profile, a log line or a reproduced failure.

## Earn its place
Every skill, step, check and default costs attention on every run that loads it. A new one comes with evidence that it helps, or a stated reason, an owner and a date to measure it. Safety guards stay on their stated reason. See the `leo-dev-ex` module (add-skill-to-organization) and its lean-writing reference.
