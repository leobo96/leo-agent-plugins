---
name: leo-triage-sentry-nonprod
description: Use when listing and triaging unresolved NON-PROD error-monitoring issues. Alias for the `leo-product-operate-nonprod-error-triage` skill — see that skill for full rules, steps and output.
argument-hint: "[window in days (default 7), or stage names to keep]"
disable-model-invocation: true
---

# Triage non-prod error-monitoring issues (alias)

This command is an alias for the `leo-product-operate-nonprod-error-triage` skill. All rules, steps and output are defined there:

- `plugins/leo-product-operate/skills/leo-product-operate-nonprod-error-triage/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-product-operate/skills/leo-product-operate-nonprod-error-triage/references/` — execution mechanics

Invoke the `leo-product-operate-nonprod-error-triage` skill directly rather than this alias when possible.
