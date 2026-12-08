# Product ops (leo-prodops)

**TL;DR:** the maintainer keeps the live product healthy: error-tracker triage for prod and non-prod, Dependabot verdicts, hotfixes and support-center articles.

## What it does

Once features ship, someone has to watch what breaks. Product ops ranks production errors by user and revenue impact, catches regressions on staging and personal stages before promotion, gives each dependency-update PR a clear verdict, rushes urgent fixes straight to production, and writes support articles so the support inbox's AI agent can answer recurring tickets. It also acts on codebase-health reports from DevEx.

## How it is built

| Skill | Purpose |
|---|---|
| `leo-prodops-prod-error-triage` | rank unresolved prod issues; findings become one umbrella PR with a sub-PR per fix |
| `leo-prodops-nonprod-error-triage` | unresolved non-prod issues grouped by stage, report only |
| `leo-prodops-triage-dependabot` | READY, NEEDS-WORK or BLOCK per Dependabot PR, from the manifest diff and CI by head SHA |
| `leo-prodops-hotfix` | branch from the base, draft PR into it, back-port; needs an `Integration branch` |
| `leo-prodops-write-support-articles` | evidence-based articles mined from resolved conversations |

The agent is `leo-product-maintain`. Error monitoring, support inbox and analytics come from vocabulary keys, so the skills name no vendor.

## Flows

**Prod incident:** triage → root cause → umbrella PR with one sub-PR per fix → QA sign-off → ship. If it cannot wait for the next promotion: hotfix into the base branch, then back-port.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `plugins/leo-prodops/agents/leo-product-maintain.md`, `plugins/leo-prodops/skills/` (5 skills)
- `plugins/leo-admin-commands/commands/`: `leo-hotfix`, `leo-triage-sentry-prod`, `leo-triage-sentry-nonprod`, `leo-triage-dependabot`
