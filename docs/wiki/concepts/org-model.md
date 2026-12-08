# Org model

The plugins model a small software company. A tech lead sizes and routes every change, the head of product is the only channel inside the product team, and QA, security, platform and product ops stand beside it as independent checkers.

## What it does

When you ask an agent for a change, it does not do everything itself. It acts like a company with roles. A tech lead decides how big the change is and who should do it. A product team turns ideas into specs, designs and code. Independent checkers sign off before anything ships. Each role has one job and a fixed set of skills, so a reviewer never grades its own work and a designer never writes production code.

One rule shapes everything else: **product roles never hand work to each other directly.** The PM does not send work to the designer, and a reviewer does not send fixes to the coder. Everything goes through the head of product, which decides who acts next.

## How it is built

```mermaid
flowchart TD
  ctpo["Tech lead (leo-ctpo)"]
  ctpo -->|directs| hop["Head of product (hub)"]
  ctpo -->|directs| pillars["QA, security, platform, product ops"]
  hop <-->|"directs, hears back"| product["PM, design, design reviewer,<br/>eng, eng reviewer"]
```

The org has three tiers. The base tier is shared by everyone: leo-constitution carries the always-on rules and the repo vocabulary, leo-guardians carries the hooks and lint rules, and leo-librarian keeps the docs and this wiki. Nothing depends on the last two.

The second tier is the tech lead, leo-ctpo, which sizes each change as tier S, M or L and routes it. The third tier is the product hub plus four independent pillars. QA and security stay outside the product team, so the team that builds a change never signs it off.

Three reviewers work as sidecars rather than as a step after the work: the design reviewer, the eng reviewer and PM review. They report verdicts to the hub, never to the role whose work they judged. Three plugins sit outside the tiers: leo-dev-ex looks after agent and codebase health, leo-soft-skills holds helpers every role uses, and leo-admin-commands holds slash commands only a person runs.

There are no exceptions to the hub rule. Even the tech lead reaches a product role only through the hub. For a code change and its review, the tech lead dispatches the head of product acting as the engineer, then acting as the eng reviewer. The hub impersonates the role and loads that role's skills first.

## Flows

### A feature from idea to ship
1. You ask for a feature. The tech lead sizes it and routes it to the head of product (`plugins/leo-ctpo/agents/leo-ctpo.md`).
2. The hub directs the PM, who turns the idea into a PRD and the PRD into tracker issues, then reports back.
3. When an issue needs design, the hub directs the designer, then the design reviewer audits the result.
4. The hub directs the engineer, then the eng reviewer reviews the diff. Fixes go back through the hub.
5. QA signs off, and security too for auth, personal-data or dependency changes. Platform ships.

### Issue assignment
The tech lead names exactly one role per issue, loads that role's skills, and checks the work is complete before reporting. The steps are in the leo-ctpo-assign-issue skill.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-ctpo/agents/leo-ctpo.md`: the routing table and tier rules
- `plugins/leo-product/agents/leo-head-of-product.md`: the hub
- `plugins/leo-product/agents/`: the five product roles
- `plugins/leo-ctpo/skills/leo-ctpo-assign-issue/references/role-assignment.md`: which skills each role loads
- `ARCHITECTURE.md`, section "Org model", and the raw source `docs/raw_sources/ORGANOGRAM_TARGET_STATE.md`
