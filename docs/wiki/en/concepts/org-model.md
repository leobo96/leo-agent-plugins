# Org model

The fourteen plugins model a small software company laid out as a star. A tech lead sizes and routes every change and is the only one that knows every worker, the head of product is the only channel inside the product team, and QA, security, platform and product ops stand beside it as independent checkers.

## What it does

When you ask an agent for a change, it does not do everything itself. It acts like a company with roles. A tech lead decides how big the change is and who should do it. A product team turns ideas into specs, designs and code. Independent checkers sign off before anything ships. Each role has one job and a fixed set of skills, so a reviewer never grades its own work and a designer never writes production code.

One rule shapes everything else: **workers do not know each other.** The PM does not send work to the designer, a reviewer does not send fixes to the coder, and the platform plugin does not know a QA skill exists. Each worker knows only its own plugin, the shared rules and its manager, which it reports to. Everything goes through the manager, which decides who acts next.

## How it is built

```mermaid
flowchart TD
  ctpo["Tech lead (leo-ctpo)"]
  ctpo -->|directs| hop["Head of product (hub)"]
  ctpo -->|directs| pillars["QA, security, platform, product ops"]
  hop <-->|"directs, hears back"| product["PM, design, design reviewer,<br/>eng, eng reviewer"]
  const["leo-constitution"] -.->|shared rules| hop
  const -.-> pillars
```

The org has three tiers. The base tier is shared by everyone: leo-constitution carries the always-on rules and the repo vocabulary and depends on nothing, leo-soft-skills holds helpers every role uses, leo-guardians carries the hooks and lint rules, leo-personal holds one person's preferences, and leo-composition-root lists which plugin provides what. Nothing depends on guardians or personal.

The second tier is the tech lead, leo-ctpo, which sizes each change as tier S, M or L and routes it. The third tier is the product hub plus the independent workers: QA, security, platform, product ops, DevEx and the librarian. QA and security stay outside the product team, so the team that builds a change never signs it off.

Three reviewers work as sidecars rather than as a step after the work: the design reviewer, the eng reviewer and PM review. They report verdicts to the hub, never to the role whose work they judged. leo-admin-commands sits outside the tiers and holds slash commands only a person runs.

How does a worker use another role's rule without knowing that role? It names the rule in plain words, for example "the quality gate", and the exact skill arrives in the manager's brief. The tech lead translates each word into a skill with the `role-words.md` table. If the brief does not name it, the worker skips that step and says so in its report. A test stops any worker plugin from declaring a dependency on another worker.

There are no exceptions to the hub rule. Even the tech lead reaches a product role only through the hub. For a code change and its review, the tech lead dispatches the head of product acting as the engineer, then acting as the eng reviewer. The hub impersonates the role and loads that role's skills first.

## Flows

### A feature from idea to ship
1. You ask for a feature. The tech lead sizes it and routes it to the head of product (`plugins/leo-ctpo/agents/leo-ctpo.md`).
2. The hub directs the PM, who turns the idea into a PRD and the PRD into tracker issues, then reports back.
3. When an issue needs design, the hub directs the designer, then the design reviewer audits the result.
4. The hub directs the engineer, then the eng reviewer reviews the diff. Fixes go back through the hub.
5. QA signs off, and security too for auth, personal-data or dependency changes. Platform ships.

### When a skill names another role
1. The tech lead must ship a PR. It looks up "quality gate" in `role-words.md` and finds QA's sign-off skill.
2. It dispatches platform with the brief: "the quality gate is QA's sign-off skill".
3. Platform's ship skill only says "check the quality gate verdict", reads the brief and finds the name.
4. Platform reports back to the tech lead. Without the name in the brief, it skips the check and flags it.

### Issue assignment
The tech lead names exactly one role per issue, loads that role's skills, and checks the work is complete before reporting. The steps are in the leo-ctpo-assign-issue skill.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-ctpo/agents/leo-ctpo.md`: the routing table and tier rules
- `plugins/leo-product/agents/leo-head-of-product.md`: the hub
- `plugins/leo-product/agents/`: the five product roles
- `plugins/leo-ctpo/skills/leo-ctpo-assign-issue/references/role-assignment.md`: which skills each role loads
- `plugins/leo-ctpo/skills/leo-ctpo-manager-playbook/references/role-words.md`: the role word to skill table
- `plugins/leo-composition-root/`: the list of modules and each plugin's dependencies
- `ARCHITECTURE.md`, "Org model" and "Dependency layers" sections, and the raw source `docs/raw_sources/communication.md`
