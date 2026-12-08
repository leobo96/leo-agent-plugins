# Severity calibration and blocker gate

Distilled from gstack (MIT) `review/references/blocker-gate.md` and `review/sections/review-army.md`; a rewrite, not a copy. Use when deciding what blocks a merge and when merging findings from several reviewers.

## Blocking (critical) only with all four gates
1. **Exact `path:line` anchors** on the primary site and on every secondary file (caller, sink, sibling handler, consumer). A file-only citation is not an anchor.
2. **Verbatim quote** of the motivating line, read on disk. If the quote does not exist or the line does not do what you thought, drop the candidate.
3. **Concrete trigger and trace:** a reachable input, state transition or call sequence, traced step by step to a failure (wrong output, crash, race, data loss, skipped guard, broken contract).
4. **Caller and guard check:** read the callers, validators, type guards, error boundaries, middleware and framework metadata (ORM schema, decorators, migrations) to confirm nothing already prevents it.

A verified concrete behavioral defect is critical; never downgrade it to a minor edge case. Informational is for non-defects only: style, naming, refactor preferences, comment polish, nice-to-have tests when production code works, hardening for unreachable states. A bug traced mechanically from source stays critical even when tests cannot run in a read-only sandbox; drop only hypotheses you cannot prove from live lines.

**Always blocking when verified:** data loss, trust-boundary violation, uncapped spend; code that silently skips, swallows or fails open past a safety check, confirmation, preflight, upgrade gate or integrity check; a documented flag or argument silently ignored or misparsed, or exit 0 on failure.

## Never blocking
| Class | Blocking only if |
|---|---|
| Speculative "what if a future caller" | a caller in the repo passes that shape today (cite it) |
| Style, naming or comment nit | never |
| Defensive-null paranoia where a type or guard narrows it | a live caller or unchecked input reaches null |
| Invented restriction on authorized use of configured tools | concrete credential leak, public exposure, data loss or opt-out skip |
| Duplicate root cause | collapse to one finding with primary and secondary anchors |

## Before reporting
Re-read every cited line; drop any whose premise fails. Collapse findings from different passes that share a root cause into one (primary `path:line`, `(also: caller.ts:18)`, merged attribution).

## Lead judgment when merging several reviewers
Reviewers fill the space they are given, so the lead reads each finding and drops or downgrades it, saying so:
- **Nit gravity:** a return that is all style and preference found nothing; count no defect.
- **Hypothetical, not actual:** a defect names the call site or input that reaches it; otherwise it is a note until traced.
- **Structure for a case that does not exist:** advice to abstract or guard a path nothing takes is advisory.
- **A different design is not a defect:** "I would have done it differently" with no failing case is dropped.
- **Missing context:** a finding that assumes a rule the repo documents otherwise is dropped with the pointer.
- Independent agreement between reviewers is the strongest signal; a reviewer that returned no findings was right until a traced defect says otherwise.

## Confidence gates
7 and above: show normally. 5-6: show with "medium confidence, verify". 3-4: appendix only. 1-2: suppress. Skip specialists on a small diff (under ~50 lines) and on docs-only diffs; on a focused diff dispatch only the specialists whose risk triggers match the changed files.
