---
name: leo-triage-sentry-prod
description: Use when triaging unresolved PROD error-monitoring issues. Alias for the `leo-prod-ops-prod-error-triage` skill — see that skill for full rules, steps and output.
argument-hint: "[error-monitoring issue ids, or empty = the findings in this conversation]"
disable-model-invocation: true
---

# Triage prod error-monitoring issues (alias)

This command is an alias for the `leo-prod-ops-prod-error-triage` skill. All rules, steps and output are defined there:

- `plugins/leo-prod-ops/skills/leo-prod-ops-prod-error-triage/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-prod-ops/skills/leo-prod-ops-prod-error-triage/references/` — execution mechanics

Invoke the `leo-prod-ops-prod-error-triage` skill directly rather than this alias when possible.
