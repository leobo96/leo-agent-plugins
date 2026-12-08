# Tech lead and routing (leo-ctpo)

**TL;DR:** `leo-ctpo` is the default agent of every session: it sizes each change as tier S, M or L, plans it, routes it to the right role, coordinates review and QA, and reports the outcome first.

## What it does

When you ask for a change, the tech lead decides how much ceremony it deserves before anyone writes code. A typo needs a one-line plan and a direct edit. A bounded change needs a short plan, one implementation and one review. A feature needs brainstorming, a written plan and your explicit "go". The tech lead also asks how many helper agents you want to pay for before it spawns any, and never claims "done" without the repo's checks.

## How it is built

```mermaid
flowchart TD
  ask["Your request"] --> size{"Size it"}
  size -->|"S: ≤3 files, edit known"| direct["One-line plan → edit → narrow checks"]
  size -->|"M: one module, known approach"| m["5-bullet plan → hub acting as leo-eng → hub acting as leo-eng-reviewer"]
  size -->|"L: feature or open design question"| l["brainstorm → written plan → your go → umbrella PR"]
  m & l --> qa["leo-qa sign-off (+ leo-security when relevant)"] --> ship["leo-platform ships"]
```

- **Tiers.** S is at most three files in one module with no new abstraction, dependency, schema or infra change. A backend logic, schema or handler change is always M. L ships as one umbrella PR with a sub-PR per task.
- **Plan first.** Tier M and L get five bullets: scope, architecture plus one alternative, behavior change, tests, PR split.
- **Agent budget.** Before the first subagent of any kind, research included, the user picks Best config, Safe, Full or Implement myself; a saved preference answers it.
- **Routing.** Product work goes to `leo-head-of-product`, which acts as the needed product role. Release and infra go to `leo-platform`, triage to `leo-prodops`, sign-off to `leo-qa` and `leo-security`.
- **Briefs** open with "load the conventions skill and use the resolved diff base", then goal, exact files, acceptance criteria and what must not change, and ask for files changed, checks run and open risks.
- **Guarded forms.** Hooks block the usual mistakes (blanket `git add`, `pkill`, merging on pending CI), so the agent gets them right the first time.

## Flows

**Issue assignment** (`leo-ctpo-assign-issue`)
1. Size each owned issue.
2. Name exactly one responsible role and why.
3. Load that role's skills before it acts.
4. Brief it, then verify completion before reporting.

**Onboarding a repo's own orchestrator.** `leo-soft-skills-manager-onboard` finds conflicts between a repo's orchestrator rules and the personal one, asks how to resolve each, and saves the answers in the repo's own skill.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `plugins/leo-ctpo/agents/leo-ctpo.md`: tiers, routing, budget, report
- `plugins/leo-ctpo/skills/leo-ctpo-assign-issue/`
- `plugins/leo-soft-skills/skills/leo-soft-skills-manager-playbook/references/`: `tiers.md`, `plan-route-brief.md`, `review.md`, `tier-l.md`, `agent-budget.md`, `e2e.md`, `ci.md`, `git.md`
- `scripts/setup/settings/leo-settings.template.json`: makes `leo-ctpo` the default agent
