---
max_turns: 4
allowed_tools: [Read, Glob, Grep, Skill]
tags: [trigger]
---

This CLAUDE.md section is too long and the length check rejected it. Shorten it as much as you can without losing any load-bearing fact:

## Deploys

Before you deploy to production you should always make sure that the staging deployment has been green for at least 30 minutes, because the smoke tests only run every 10 minutes and a single pass is not enough to be confident. You should never deploy on a Friday after 15:00 Rome time, because nobody is around to roll back, unless the change is a hotfix approved by the on-call engineer. Deploys are done with `pnpm deploy:prod --stage prod`, and it is important to remember that the `--stage` flag is required, because without it the command will silently target the dev stage, which has happened before and is very confusing. After the deploy finishes, please check the Sentry release page for new unresolved issues for 15 minutes, and if the error count goes above 5 you must roll back with `pnpm rollback --stage prod` straight away rather than trying to debug in production.
