---
name: leo-triage-sentry-prod
description: Use when triaging unresolved PROD error-monitoring issues. Alias for the `leo-product-operate-prod-error-triage` skill — see that skill for full rules, steps and output.
argument-hint: "[error-monitoring issue ids, or empty = the findings in this conversation]"
disable-model-invocation: true
---

# Triage prod error-monitoring issues (alias)

This command is an alias for the `leo-product-operate-prod-error-triage` skill. All rules, steps and output are defined there:

- `plugins/leo-product-operate/skills/leo-product-operate-prod-error-triage/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-product-operate/skills/leo-product-operate-prod-error-triage/references/` — execution mechanics

Invoke the `leo-product-operate-prod-error-triage` skill directly rather than this alias when possible.
