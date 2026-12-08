---
name: leo-product-eng-reviewer-convention-audit
description: Use when auditing the current git diff against this repo's committed conventions (CLAUDE.md, .claude/rules/*.md) and reporting violations as file:line with a suggested fix.
---
# Conventions Review

Reviewer sidecar of the hands (designer/coder) — watches what they produce without being downstream of them. Same layer as product-engineer (`Layer 3 — Reviewer sidecar`). Audits conventions on both designer and coder output; reports findings to the maintainer layer.

## Overview

Audits the current git diff against this repo's committed conventions (`CLAUDE.md`, `.claude/rules/*.md`) and reports violations as `file:line` with a suggested fix. This is a grep-and-read checklist, not a general code reviewer — it only flags the specific rules below. For correctness bugs or general quality, use `code-review` / `simplify` instead; run this alongside or after those.

## When to use

- Before opening a PR, or before marking a draft PR ready.
- When asked to "review my diff", "check conventions", "audit the branch against CLAUDE.md".
- NOT for leo-design/UX review, NOT for finding logic bugs — scope is convention-conformance only.

## Procedure

see `references/conventions-execution.md`.

## Output format

```
## Conventions review — <diff scope>

### <Convention name> (N)
- `path/file.ts:123` — <one-line description>. Fix: <suggested fix>.

### <Convention name> (0)
No violations found.
```

If the diff is empty, report that instead of a findings list.

## Common mistakes

- Flagging a grep hit without opening the file — context lines, comments, and removed lines produce false positives.
- Treating a read-schema `.optional()` and a write-schema `.nullable()` as the same violation — they're opposite-direction misuses of the same pair of rules; name which direction is wrong.
- Calling a mapper "single-use" from a repo-wide grep that missed a test-only second caller — grep the export name, not just the diff.
- Padding the report with unrelated style opinions; this skill's scope is exactly the rule table above.

## References

- `references/reviewer-areas.md`: the per-area checklists (Backend, Copy, Secrets, E2E scoring, E2E coverage) that the `leo-eng-reviewer` agent applies.

## Also covers

- **Frontend diff audit:** When auditing the branch's frontend diff for reuse and extraction: read `references/frontend-diff-audit.md`.

- **Technical UI audit (report only):** When asked to audit a built web UI across accessibility, performance, theming, responsive and integrity with P0-P3 severity: read `references/technical-audit.md`.

- **Gate integrity:** when the diff touches a test, threshold, timeout, lint rule, CI job or snapshot: read `references/gate-integrity.md`.
- **Review method:** PR type, two passes, fix-first, sideways sweep: read `references/review-method.md`. Risk categories (enum completeness, trust boundaries, races, test-diff checks): `references/risk-categories.md`.

- **What blocks a merge, merging several reviewers, confidence gates:** read `references/severity-calibration.md`.
