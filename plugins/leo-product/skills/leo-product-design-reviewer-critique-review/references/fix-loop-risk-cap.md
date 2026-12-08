# Fix loop: rate, fix, re-rate, with a risk cap

Distilled from gstack (MIT) `plan-design-review` and `design-review`; a rewrite, not a copy. Applies when a design review also fixes (see `feedback-and-fix-loop.md`).

## Rate and re-rate
For each dimension (information architecture, interaction states, user journey and emotional arc, slop risk, design-system alignment, responsive and accessibility, unresolved decisions): rate 0-10 with the reason, explain what would make it a 10, propose the fix, **apply only the approved fix**, then re-rate and say why the score moved. Never edit first and ask afterward. An unresolved hard rejection caps that dimension below 8. A score is not measured success: never add scope just to reach 10. Rate the whole plan first ("3/10: it says what the backend does but never what the user sees").

## One fix, one commit, re-verify
Locate the source, fix the smallest thing, commit each fix atomically, re-test with before and after screenshots, and classify the result (verified, best-effort, reverted). Add a regression test when the defect is behavioral; CSS-only defects may use browser evidence.

## Self-regulation (every 5 fixes, and after any revert)
```
risk starts at 0%
each revert                              +15%
each CSS-only file change                +0%
each component file (JSX/TSX) change     +5% per file
after fix 10                             +1% per further fix
touching unrelated files                 +20%
```
Risk over 20%: stop, show what is done, ask whether to continue. Hard cap: 30 fixes per run, whatever remains.
