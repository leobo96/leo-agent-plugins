# Tech lead and routing

The tech lead is the default agent of every session. It sizes each change as tier S, M or L, plans it, routes it to the right role, coordinates review and QA, and reports the outcome first.

## What it does

When you ask for a change, the tech lead decides how much ceremony it deserves before anyone writes code. A typo needs a one-line plan and a direct edit. A bounded change needs a short plan, one implementation and one review. A feature needs brainstorming, a written plan and your explicit go-ahead. The tech lead also asks how many helper agents you want to pay for before it spawns any, and never claims a change is done without running the repo's checks.

## How it is built

```mermaid
flowchart TD
  ask["Your request"] --> size{"Size it"}
  size -->|S| direct["One-line plan, edit, narrow checks"]
  size -->|M| m["Five-bullet plan, engineer, eng reviewer"]
  size -->|L| l["Brainstorm, written plan, your go, umbrella PR"]
  m --> qa["QA sign-off, plus security when relevant"]
  l --> qa
  qa --> ship["Platform ships"]
```

Tier S is at most three files in one module, with no new abstraction, dependency, schema or infrastructure change, and the exact edit known. Any backend logic, schema or handler change is at least tier M. Tier M is one module with a known approach. Tier L is a feature or an open design question, and ships as one umbrella PR with a sub-PR per task.

Tiers M and L start with a five-bullet plan: scope, the architecture plus one alternative, the behavior change, tests, and how the work splits into PRs. Impersonating a role needs no budget; before the first spawn of any kind, research included, you pick a budget: best config, safe, full, or implement myself by impersonating lane by lane. A saved preference answers the question for you.

The tech lead reaches every role directly: PM, designer, engineer and their reviewers, platform for release and infrastructure, product ops for triage, QA and security for sign-off, and DevEx for agent health; the librarian is a library, reached through its skill aliases. Impersonation is the default transport, with lane-load; spawning needs a stated motivation: independence, real parallelism, context protection, or tool restrictions to enforce. Because workers do not know each other, a brief declares intents and preconditions, for example "the quality gate", and the registry alias resolves them to the role's agent, never to one of its skills. Every brief names the goal, the exact files, the acceptance criteria and what must not change, and asks for the files changed, the checks run and any open risks. Hooks block the usual mistakes, such as a blanket `git add`, `pkill`, or merging while CI is pending, so the agent learns to get them right the first time.

## Flows

### Issue assignment
1. Size each owned issue.
2. Name exactly one responsible role, and why.
3. Impersonate that role loading only the needed lane, or spawn it with a stated motivation.
4. Brief it, then verify the work is complete before reporting.

### Briefing a worker
1. The tech lead has a tier M PR to ship.
2. "Quality gate" and "security gate" resolve in `registry.md` to the QA and security agents, not to their sign-off skills.
3. Both gates run in a fresh session for independence, and the verdicts return to the tech lead.
4. Only with the verdicts does the tech lead impersonate or spawn platform to ship.

### Onboarding a repo's own orchestrator
Some repos have their own orchestrator rules. The leo-ctpo-manager-onboard skill finds conflicts between those and the personal rules, asks how to resolve each one, and saves the answers in the repo's own skill.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-ctpo/agents/leo-ctpo.md`: tiers, routing, budget and report
- `plugins/leo-ctpo/skills/leo-ctpo-assign-issue/`: issue assignment
- `plugins/leo-shared/skills/leo-shared-routing/references/`: one file per topic, from tiers to git, plus `registry.md`
- `plugins/leo-ctpo/`: which plugin provides what
- `scripts/setup/settings/leo-settings.template.json`: makes the tech lead the default agent
