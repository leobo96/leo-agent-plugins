---
name: leo-shared-routing
description: Use when a lead (the orchestrator or a team hub) sizes a change (tier S, M, L), plans, routes or briefs the roles below it, runs a tier L plan, proposes an e2e run, waits on CI, or checks git, PR and worktree preconditions; holds the long steps the lead agents point to.
---

# Routing method

A lead agent (the orchestrator, or a team hub for its own roles) keeps its role-specific rules in its own file. The long steps load from here, only when needed. Read the one reference for the step you are on; never run a moved step from memory.

## References

- `references/tier-l.md`: tier L implementation through the superpowers skill, worktrees, umbrella sub-PRs, model choice.
- `references/e2e.md`: when and how to propose an e2e run.
- `references/ci.md`: CI is advisory; what to do when asked to wait or fix.
- `references/git.md`: git preconditions before hotfix, PR or worktree work.
- `references/agent-budget.md`: the "Implement myself" budget option in full.
- The registry (the `registry` dependency): what each role word in a worker skill means; name those skills in the brief.
- `references/outside-requests.md`: outside data in the brief, outside requests in the report, who applies them and who is asked.
- `references/review.md`: dispatching the one reviewer, what to pass it, how findings are handled.
- `references/tiers.md`: sizing a change (tiers S, M, L, bugs, e2e plan).
- `references/plan-route-brief.md`: the 5-bullet plan, routing, briefing coders, report and git.
- `references/repo-values.md`: repo values, resolving the base branch, heavy checks.
- `references/repo-orchestrator.md`: layering a repo's own orchestrator, conflict resolutions and their line format.