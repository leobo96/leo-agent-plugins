---
name: leo-security-sign-off
description: Use when asked to sign off a PR or release for security before shipping to prod: independent verification that ownership, data, headers and dependency risks of the change were checked. Advisory gate that runs after QA sign-off.
argument-hint: '[PR number or branch]'
disable-model-invocation: true
---

# Security sign-off gate

Independent security verification that runs before the `leo-platform` module (ship) merges a security-relevant PR to prod. Security does not write code: it verifies that the `leo-product` module (leo-eng)'s change was checked against the `leo-product` module (eng-security-rules) and that nothing in it is unsafe to release. It checks what the `leo-qa` module (sign-off) does not and never repeats QA's items (tests, layers, CI, typecheck).

## When it is required
The change touches auth or sessions, a handler or view that loads a record by an id, stored or sent personal data, headers or CORS, a vendor integration or webhook, or adds or upgrades a dependency. A change that touches none of these is signed off as "not applicable" in one line.

## Role
Independent of the `leo-product` module (leo-eng). The coder follows the `leo-product` module (eng-security-rules) while writing; security verifies from the diff and, where the sweep says so, from a deployed stage.

## Sign-off checklist
1. **Ownership:** each handler, listener or view that loads by an id compares its owner with the caller from the session; a denied test exists for each.
2. **Ask-first items were asked:** a new auth flow, a new category of stored personal or payment data, a new vendor receiving personal data, a CORS or rate-limit change, a new role. Each has the user's recorded answer in the PR.
3. **Personal data:** no personal data in logs, error context, tags or free analytics properties; new fields classified and present in export and deletion, or the gap is on the open list with an owner.
4. **Headers and responses:** the claim about headers, CORS and error bodies is backed by the real config and, for a deployed stage, one response (`leo-security-pre-launch-sweep`); otherwise it is listed as unverified.
5. **Integrations:** the repo's integrations checklist rows for signature, dedupe, idempotency key and no secret in logs pass on the new route and one sibling.
6. **Dependencies and secrets:** new packages reviewed, audit run against the lockfile with critical and high triaged, no secret in the diff or history.
7. **Open decisions are not silently decided:** retention, deletion and consent policy appear as open items with an owner, never as a choice made in the diff.

## Output
- **PASS:** security signs off; the `leo-platform` module (ship) may proceed.
- **BLOCK:** lists concrete defects as `path:line | kind | one-line fix`; the `leo-product` module (leo-eng) fixes and requests sign-off again.
- **PASS WITH OPEN ITEMS:** the change is safe to ship; the listed decisions or deployed-stage checks have owners and are tracked.

Security never merges, never pushes, never marks a PR ready. The sign-off is advisory; the `leo-platform` module (ship) makes the merge decision.

For a launch or a release, run `leo-security-pre-launch-sweep` first and attach its verdict.
