# Diff review method

Distilled from gstack (MIT) `review/checklist.md`; a rewrite of the model-usable method, not a copy. It frames a diff review around conventions; the risk categories are in `risk-categories.md`, gates in `gate-integrity.md`.

## 1. PR type first
Write `PR type: <type>` as the first line, decided from the changed paths:
- **docs-only:** only Markdown or text under docs, README, CHANGELOG, and none is a prompt, template or skill file.
- **CI/infra:** workflows, CI config, Dockerfiles, Terraform, SST, Kubernetes manifests.
- **scripts/tooling:** shell, Makefile, lint and format config.
- **application:** everything else, and any path you cannot place. When in doubt, application.
- **mixed:** more than one.

Application and mixed diffs run every category. On the others, always run gate integrity, shell injection, completeness gaps, CI pipeline and repo-convention fit; report every other category whose subject is absent once, in one line: `Not applicable (PR type: <type>)`.

## 2. Two passes
- **Pass 1, critical:** data safety (SQL, races), trust boundaries, injection, enum completeness, gate integrity.
- **Pass 2, informational:** the rest. Lower severity, still actioned.

## 3. Fix-first
- **Auto-fix:** mechanical changes a senior would apply without discussion: dead code, unused variables, magic numbers to constants, stale comments, version or path mismatches, inline styles.
- **Ask:** anything where reasonable engineers could disagree: security, races, design decisions, fixes over ~20 lines, removing functionality, anything changing user-visible behavior, enum completeness, any gate finding.
- Critical findings lean to ask; informational lean to auto-fix.

## 4. Sideways sweep (before rating any finding)
A finding is a defect class, not a line.
- **Siblings:** grep the same pattern at every other ingress and call site (routes, handlers, workers, webhooks, cron, hooks). Rate on the worst sibling; list siblings under one finding.
- **Forced critical, never downgraded:** data loss, a trust-boundary violation (auth, tenancy, signature, redaction or consent skipped), uncapped spend (a paid call, retry or loop with no cap).
- **New cache in front of a guarded or metered call:** name every policy check a hit skips (auth, quota, consent, rate limit, freshness). A hit that skips one is a trust-boundary violation.
- **Imports moved static to dynamic:** list the top-level side effects no longer loaded (registrations, schema setup, env validation) and who reads each registry.
- **Changed function with parity claims:** find mirrored helpers, docstrings and parity tests that claim parity and flag each one left unchanged.
- **Pool query inside a caller's transaction on a hot path:** holds two connections and cannot see the transaction's writes.

## 5. Test and size probes
- **Mutation probe:** for each test the change adds, invert one condition the change adds (flip a comparison, drop a branch) and run that test. A test that stays green is a finding: it does not pin the behavior.
- **Size:** about 100 changed lines is a good review unit; about 1000 should be split. A refactor and a feature in one change are split. A small diff that pushes a file past about 1000 lines is a finding.
- **Dependency upgrades:** one package per change, changelog read, lockfile diff checked for unrelated bumps.

## 6. Severity
Prefix each finding: `Critical` (blocks merge), `Required` (fix before merge, no prefix needed on NEEDS INPUT lines), `Nit`, `Optional`, `FYI`. Forced-critical items in section 4 are always `Critical`.

## 7. Output
Terse: one line for the problem, one line for the fix, `file:line`. No preamble, no "looks good overall". Sections: `AUTO-FIXED` and `NEEDS INPUT`; none found: `No issues found.`
