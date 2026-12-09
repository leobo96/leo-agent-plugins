# Product ops

The maintainer keeps the live product healthy: it triages errors in production and elsewhere, gives Dependabot PRs a verdict, rushes hotfixes, and writes support-center articles.

## What it does

Once features ship, someone has to watch what breaks. Product ops ranks production errors by their impact on users and revenue, and catches regressions on staging and personal stages before promotion. It gives each dependency-update PR a clear verdict, rushes urgent fixes straight to production, and writes support articles so the support inbox's AI agent can answer recurring tickets. It also acts on codebase-health reports from DevEx.

## How it is built

The agent is leo-product-maintain, with five skills named `leo-prod-ops-` plus the job:

| Job | What it does |
|---|---|
| Prod error triage | Ranks unresolved production issues; findings become one umbrella PR with a sub-PR per fix |
| Non-prod error triage | Groups unresolved issues by stage; reports only |
| Triage Dependabot | Gives each PR a verdict of ready, needs work or block, from the manifest diff and its CI |
| Hotfix | Branches from the base, opens a draft PR into it, then back-ports |
| Write support articles | Mines resolved conversations for evidence-based articles |

The error monitor, support inbox and analytics tool come from vocabulary keys, so the skills name no vendor.

## Flows

### A production incident
1. Triage, then find the root cause.
2. Open an umbrella PR with one sub-PR per fix.
3. QA signs off, then the fix ships.

If it cannot wait for the next promotion, it goes out as a hotfix into the base branch and is back-ported afterwards.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-prod-ops/agents/leo-product-maintain.md` and `plugins/leo-prod-ops/skills/`: the agent and its skills
- `plugins/leo-admin-commands/commands/`: the hotfix, triage and Dependabot slash commands
