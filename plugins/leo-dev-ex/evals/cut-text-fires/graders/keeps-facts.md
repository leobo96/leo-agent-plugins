---
type: llm
weight: 1
---

The reply is a shorter version of the Deploys section (clearly fewer words than the original) that still states ALL of these facts: staging green at least 30 minutes; no Friday deploys after 15:00 Rome time unless an on-call-approved hotfix; the command `pnpm deploy:prod --stage prod` with `--stage` required (omitting it targets dev); watch Sentry for 15 minutes after deploy; roll back with `pnpm rollback --stage prod` if errors exceed 5. Fail if any fact is missing or changed, or if the reply is not shorter.
