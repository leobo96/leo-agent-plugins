# Org model: who does what, and who talks to whom

**TL;DR:** the plugins model a small software company. `leo-ctpo` (tech lead) sizes and routes every change, `leo-head-of-product` is the only channel inside the product team, and QA, security, platform and prodops are independent pillars beside it.

## What it does

When you ask an agent for a change, it does not do everything itself. It acts like a company with roles. A tech lead decides how big the change is and who should do it. A product team turns ideas into specs, designs and code. Independent checkers sign off before anything ships. Each role has one job and a fixed set of skills, so a reviewer never grades its own work and a designer never writes production code.

The org has one rule that shapes everything else: **product roles never hand work to each other directly.** The PM does not send work to the designer, and a reviewer does not send fixes to the coder. Everything goes through the head of product, which decides who acts next.

## How it is built

```mermaid
flowchart TD
  ctpo["leo-ctpo<br/>Tier 2 · tech lead"]
  hop["leo-head-of-product<br/>product hub"]
  qa["leo-qa<br/>sign-off gate"]
  sec["leo-security<br/>sign-off after QA"]
  plat["leo-platform<br/>ship, promote, CI/CD"]
  ops["leo-prodops<br/>triage, Dependabot"]
  ctpo -->|directs| hop & qa & sec & plat & ops
  subgraph product["Product team (sub-tier 2)"]
    pm["leo-pm"] ; design["leo-design"] ; designrev["leo-design-reviewer"]
    eng["leo-eng"] ; engrev["leo-eng-reviewer"]
  end
  hop -->|directs| pm & design & designrev & eng & engrev
  pm & design & designrev & eng & engrev -.->|reports when done| hop
```

- **Tier 1, base:** `leo-constitution` (always-on rules and the repo vocabulary), `leo-guardians` (hooks and lint), `leo-librarian` (docs and this wiki). Nothing depends on the last two.
- **Tier 2:** `leo-ctpo` sizes each change as tier S, M or L and routes it.
- **Tier 3:** the product hub plus four independent pillars. QA and security stay outside the product team, so the team that builds a change never signs it off.
- **Sidecar reviewers:** `leo-design-reviewer`, `leo-eng-reviewer` and PM review (the `leo-product-pm-reviewer` skill) oversee work without being a step after it. They report verdicts to the hub, never to the doer.
- **Outside the tiers:** `leo-dev-ex` (agent and codebase health), `leo-soft-skills` (helpers every role uses), `leo-admin-commands` (user-only slash commands).

There are no exceptions: even `leo-ctpo` reaches a product role only through the hub. For a single task, such as a code change and its review, `leo-ctpo` dispatches `leo-head-of-product` acting as `leo-eng`, then acting as `leo-eng-reviewer`. The hub impersonates the role and loads that role's skills first.

## Flows

**Feature from idea to ship**
1. You ask for a feature. `leo-ctpo` sizes it and routes it to `leo-head-of-product` (`plugins/leo-ctpo/agents/leo-ctpo.md`).
2. The hub directs `leo-pm`: idea → PRD → tracker issues (`leo-product-pm-idea-to-prd`, `leo-product-pm-prd-to-tracker-work`). `leo-pm` reports back.
3. The hub directs `leo-design` when the issue needs design, then `leo-design-reviewer` audits the design.
4. The hub directs `leo-eng`, then `leo-eng-reviewer` reviews the diff. Fixes go back through the hub.
5. `leo-qa` signs off, plus `leo-security` for auth, personal-data or dependency changes. `leo-platform` ships.

**Issue assignment.** `leo-ctpo` names exactly one role per issue, loads that role's skills, and checks completion before reporting (`leo-ctpo-assign-issue`).

## Where the code lives

*Verify against the live tree; this may be stale.*
- `plugins/leo-ctpo/agents/leo-ctpo.md`: routing table and tier rules
- `plugins/leo-product/agents/leo-head-of-product.md`: the hub
- `plugins/leo-product/agents/`: the five product roles
- `plugins/leo-ctpo/skills/leo-ctpo-assign-issue/references/role-assignment.md`: role → skills table
- `ARCHITECTURE.md` § Org model; raw source `docs/raw_sources/ORGANOGRAM_TARGET_STATE.md`
