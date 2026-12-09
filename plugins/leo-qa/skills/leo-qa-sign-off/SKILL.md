---
name: leo-qa-sign-off
description: Use when asked to sign off a PR before shipping to prod — independent QA verification that the change is tested, verified, and safe to release. Blocks ship until QA signs off.
argument-hint: '[PR number or branch]'
disable-model-invocation: true
---

# QA sign-off gate

Independent QA verification that runs before the `leo-platform` module (ship) merges a PR to prod. QA does not write code — it verifies that the `leo-product` module (leo-eng)'s work is complete, tested, and safe to release.

## Role

QA is independent of the `leo-product` module (leo-eng). The coder writes code and self-tests; QA verifies independently before anything ships to prod.

## Sign-off checklist

Before signing off, QA verifies each item:

1. **Verification complete:** `leo-qa-debug-bug-fix-verification` has been run — root cause found, fix verified, failing test written first
2. **Test layers correct:** `leo-qa-test-architecture-rules` layer rules followed — static → unit → UI, one layer per behavior, no component tests over stories
3. **E2E coverage:** Critical journeys have Playwright specs; UI changes update or add e2e specs that cover them
4. **No flaky tests:** No silent-pass guards, no `toHaveBeenCalledWith` on UI tests, no observability spying
5. **CI green:** `leo-qa-ci-failure-fixer` has resolved any CI failures; no red checks remain
6. **Typecheck clean:** Root typecheck passes on affected packages

## Output

- **PASS:** QA signs off — the `leo-platform` module (ship) may proceed to merge and promote
- **BLOCK:** QA blocks — lists concrete defects as `path:line | kind | one-line fix`, coder fixes and re-requests sign-off

QA never merges, never pushes, never marks a PR ready. The sign-off is advisory; the `leo-platform` module (ship) (platform) makes the merge decision.

For a launch or a release that ships UI, run `leo-qa-pre-launch-sweep` first and attach its verdict to the sign-off.

A feature with a purchase, redeem, sign-up, invite or transactional email also needs `leo-qa-journey-walk`; attach its `Journey walk:` line to the sign-off, and BLOCK on a broken row or an unwalked payment, sign-up or redeem row.

A change touching auth, record ownership, personal data, headers, an integration or a dependency also needs the `leo-security` module (sign-off) (plugin the `leo-security` module); QA does not check those.


## References
- Coverage of the diff, regression rule, red-suite triage: `references/coverage-audit.md`.
- A plan or PRD exists: `references/plan-completion-audit.md`.
