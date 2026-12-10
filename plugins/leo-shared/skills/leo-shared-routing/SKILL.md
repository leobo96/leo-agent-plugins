---
name: leo-shared-routing
description: Use when a lead (the orchestrator) sizes a change (tier S, M, L), plans, routes or briefs the roles below it, runs a tier L plan, proposes an e2e run, waits on CI, or checks git, PR and worktree preconditions; holds the long steps the lead agents cite.
---

# Routing method

The orchestrator keeps its role-specific rules in its own file. The long steps load from here, only when needed. Read the one reference for the step you are on; never run a moved step from memory.

## References

- `references/flow.md`: sizing (tiers S, M, L, bugs, e2e plan), the 5-bullet plan, routing and briefing, the one reviewer pass, the agent budget, repo values and heavy checks.
- `references/tier-l.md`: tier L implementation through the superpowers skill, worktrees, umbrella sub-PRs, model choice.
- `references/checks.md`: when and how to propose an e2e run, CI (advisory), git preconditions.
- `references/outside-requests.md`: outside data in the brief, outside requests in the report, who applies them and who is asked.
- `references/repo-orchestrator.md`: layering a repo's own orchestrator, conflict resolutions and their line format.
- The registry (the `registry` dependency): what each role word in a worker skill means; name those skills in the brief.
