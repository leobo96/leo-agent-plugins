# Org model

The sixteen plugins model a small software company laid out as a star. A tech lead sizes and routes every change, reaches each role directly by impersonating it by default, and QA, security, platform and product ops stand beside the product team as independent checkers and operators.

## What it does

When you ask an agent for a change, it does not do everything itself. It acts like a company with roles. A tech lead decides how big the change is and who should do it. A product team turns ideas into specs, designs and code. Independent checkers sign off before anything ships. Each role has one job and a fixed set of skills, so a reviewer never grades its own work and a designer never writes production code.

One rule shapes everything else: **workers do not know each other.** The PM does not send work to the designer, a reviewer does not send fixes to the coder, and the platform plugin does not know a QA skill exists. Each worker knows only its own plugin and the shared rules, and reports to the tech lead, which decides who acts next.

## How it is built

Every plugin is a module of one of three kinds. In role modules (tech lead, product, QA, security, platform, product ops and DevEx) the agent is the interface: a caller declares an intent, for example "quality gate", and the registry alias resolves it to the role's agent, never to one of its skills. Skills are the role's private implementation, reached through the lanes its agent file declares. In library modules (shared, adapters, registry, comms, admin, librarian, copywriter and visual) there is no agent facade: the interface is the skill, port or command the alias names. leo-guardians is the enforced case: hooks and lint rules that act on their own and expose nothing to call.

The same role interface has two transports. Impersonation is the default: the tech lead resolves the intent through the registry, loads only the lane's skill plus the role's always-on skills, adopts its contract and closes with its report. Spawning a subagent is the motivated exception, only for independence, real parallelism, context protection, or tool restrictions the harness must enforce. A reviewer or gate is never impersonated by the session that produced the work it judges.

```mermaid
flowchart TD
  router["Tech lead (leo-ctpo)"]
  router -->|impersonates or spawns| product["Product team<br/>PM, design, eng and reviewers"]
  router -->|impersonates or spawns| pillars["QA, security, platform, product ops"]
  registry["Registry: alias, intent → agent or skill"] -.-> router
  guardians["leo-guardians (enforced)"] -.->|hooks and lint| router
```

The org has three tiers. The first holds libraries and the enforced module: leo-comms and leo-librarian for communication and documentation, leo-guardians for hooks and lint. The second tier is the tech lead, leo-ctpo, which sizes each change as tier S, M or L and routes it. The third tier is the product roles plus the independent workers: QA, security, platform and product ops. QA and security stay outside the product team, so the team that builds a change never signs it off. Outside the tiers sit DevEx, which is a role, and the shared, admin, registry, adapters, copywriter and visual libraries. The last of these is the visual communication library: foundations shared by every surface, web design, slide design, the parallel visual reviewer and design-context initialisation, while product and interface design stays with the product team.

The product team has no single facade: the interface is the sub-role's agent, PM, designer, engineer and their reviewers, including the prototype builder and reviewer. The tech lead reaches each one directly, one at a time, and each reports back to it. There are no direct peer-to-peer edges among product roles: the PM never dispatches the designer and the engineer never dispatches the design reviewer.

Reviewers work as sidecars rather than as a step after the work: PM review, design critique, prototype critique and the eng convention audit. They are the independence case of the two transports, so they run spawned or in a fresh session and report verdicts to the tech lead, never to the role whose work they judged.

## Flows

### A feature from idea to ship
1. You ask for a feature. The tech lead sizes it and reaches the PM (`plugins/leo-ctpo/agents/leo-ctpo.md`).
2. The PM turns the idea into a PRD and the PRD into tracker issues, then reports back.
3. When an issue needs design, the tech lead impersonates the designer; the design reviewer audits the result in a fresh session.
4. The tech lead impersonates the engineer for implementation; the eng reviewer reviews the diff spawned. Fixes go back through the tech lead.
5. QA signs off, and security too for auth, personal-data or dependency changes. Platform ships.

### When a skill names another role
1. A ship skill only says "check the quality gate verdict".
2. The quality gate alias resolves in the registry to the QA agent, not to its sign-off skill.
3. The gate runs in a fresh session, because whoever produced or repaired the work cannot sign it off.
4. The verdict returns to the tech lead, which decides whether to ship.

### Issue assignment
The tech lead names exactly one role per issue, impersonates it loading only the needed lane or spawns it with a stated motivation, and checks the work is complete before reporting. The steps are in the leo-ctpo-assign-issue skill.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-ctpo/agents/leo-ctpo.md`: routing, tiers and the agent budget
- `plugins/leo-product/agents/`: the eight product agents
- `plugins/leo-registry/skills/leo-registry/references/registry.md`: the alias table, intent → agent or skill
- `plugins/leo-registry/skills/leo-registry/references/modules.md`: each module's kind and contents
- `ARCHITECTURE.md`, "Module kinds and transports", "Org model" and "Dependency layers" sections
