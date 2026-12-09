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

Tiers M and L start with a five-bullet plan: scope, the architecture plus one alternative, the behavior change, tests, and how the work splits into PRs. Before the first helper agent of any kind, research included, you pick a budget: best config, safe, full, or implement myself. A saved preference answers the question for you.

The tech lead delegates only to its direct reports: the head of product (which acts as whichever product role is needed), platform for release and infrastructure, product ops for triage, QA and security for sign-off, DevEx for agent health and the librarian for docs. It never dispatches the designer, the design reviewer, the coder or the eng reviewer directly. Because workers do not know each other, a brief also carries the exact skill for each role word the work names, for example "the quality gate". The tech lead looks it up in the `registry.md` table. Every brief names the goal, the exact files, the acceptance criteria and what must not change, and asks for the files changed, the checks run and any open risks. Hooks block the usual mistakes, such as a blanket `git add`, `pkill`, or merging while CI is pending, so the agent learns to get them right the first time.

## Flows

### Issue assignment
1. Size each owned issue.
2. Name exactly one responsible role, and why.
3. Load that role's skills before it acts.
4. Brief it, then verify the work is complete before reporting.

### Briefing a worker
1. The tech lead has a tier M PR to ship.
2. It looks up "quality gate" and "security gate" in `registry.md` and finds the QA and security sign-off skills.
3. It dispatches platform with the goal, files, criteria and the two named skills.
4. If a name is missing, platform skips the check and says so in its report, and the tech lead decides how to go on.

### Onboarding a repo's own orchestrator
Some repos have their own orchestrator rules. The leo-router-manager-onboard skill finds conflicts between those and the personal rules, asks how to resolve each one, and saves the answers in the repo's own skill.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-router/agents/leo-router.md`: tiers, routing, budget and report
- `plugins/leo-router/skills/leo-router-assign-issue/`: issue assignment
- `plugins/leo-router/skills/leo-router-manager-playbook/references/`: one file per topic, from tiers to git, plus `registry.md`
- `plugins/leo-composition-root/`: which plugin provides what
- `scripts/setup/settings/leo-settings.template.json`: makes the tech lead the default agent
