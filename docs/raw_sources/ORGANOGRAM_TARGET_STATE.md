> **Superseded (historical):** written before the 13-plugin layout (`leo-registry`, `leo-shared`, `leo-ctpo` and others). Plugin names below may be old; see ARCHITECTURE.md and `plugins/leo-registry/skills/leo-registry/references/modules.md` for the current state.

# Organigram — Target State (Tiered Org with Team-Lead Routing)

## Tier Model

### Tier 2 — Tech Lead
- `leo-ctpo` — Routes org-wide roles, impersonates each. Directs all Tier 3 pillars.

### Tier 3 — Siblings under Tech Lead
- `leo-head-of-product` — Product team orchestrator (sub-tier 1 inside product team)
- `product-qa` — Independent verification, sign-off gate
- `leo-security` — Independent security verification and sign-off gate (peer of QA, outside product). Runs after QA sign-off for a security-relevant change.
- `product-platform` — Ship, promote, CI/CD, git flow, back-port, SST ops
- `product-operate` — Triage, Dependabot, Sentry, live product ops

### Layer 1 — Base (no deps)
- `core-plugin` — Core + FCIS
- `leo-librarian` — Docs governance and wiki curation. Linked only to the core plugin (leo-constitution): nothing else feeds it and no role depends on it.
- `leo-guardians` — Session and tool hooks, workflow guards, Biome lint plugins; loads the constitution core. Linked only to the core plugin: no role depends on it.

### User-Only Commands
- `commands` — User-invoked entry points

## Inside Product Team (sub-hierarchy under leo-head-of-product)

### Sub-tier 1: leo-head-of-product
- `leo-head-of-product` — Sole communication hub for product team. Directs all sub-tier 2 members. Receives reports from all sub-tier 2 members.

### Sub-tier 2 — Sibling sub-teams (all report to leo-head-of-product only)

**PM sub-team:**
- `product-leo-pm` — PM orchestrates product team. Reports to leo-head-of-product.
- `product-leo-pm-reviewer` — Sidecar PRD quality review. Shares no skills with PM. Reports to leo-head-of-product.

**Design sub-team:**
- `product-leo-design` — Canvas, UI motion, UX. Shares leo-design skills with leo-design-reviewer. Reports to leo-head-of-product.
- `product-leo-design-reviewer` — Design critique review. Shares leo-design skills with designer. Reports to leo-head-of-product.

**Eng sub-team:**
- `product-leo-eng` — Writes code, fixes own CI failures. Shares leo-eng skills with leo-eng-reviewer. Reports to leo-head-of-product.
- `product-leo-eng-reviewer` — Sidecar: checks conventions, shares leo-eng skills. Reports to leo-head-of-product.

## Edges

### Tech-lead directs (Tier 2 → Tier 3)
| From | To | Label |
|------|-----|-------|
| leo-ctpo | leo-head-of-product | directs |
| leo-ctpo | product-qa | directs |
| leo-ctpo | product-platform | directs |
| leo-ctpo | product-operate | directs |
| leo-ctpo | leo-security | directs |

### Sub-tier 2 → Sub-tier 1 (reports when done)
| From | To | Label |
|------|-----|-------|
| product-leo-pm | leo-head-of-product | reports when done |
| product-leo-pm-reviewer | leo-head-of-product | reports when done |
| product-leo-design | leo-head-of-product | reports when done |
| product-leo-design-reviewer | leo-head-of-product | reports when done |
| product-leo-eng | leo-head-of-product | reports when done |
| product-leo-eng-reviewer | leo-head-of-product | reports when done |

### Sub-tier 1 → Sub-tier 2 (directs)
| From | To | Label |
|------|-----|-------|
| leo-head-of-product | product-leo-pm | directs |
| leo-head-of-product | product-leo-pm-reviewer | directs |
| leo-head-of-product | product-leo-design | directs |
| leo-head-of-product | product-leo-design-reviewer | directs |
| leo-head-of-product | product-leo-eng | directs |
| leo-head-of-product | product-leo-eng-reviewer | directs |

### Base layer
| From | To | Label |
|------|-----|-------|
| core-plugin | leo-ctpo | feeds |
| core-plugin | commands | feeds |
| core-plugin | leo-librarian | feeds |
| core-plugin | leo-guardians | feeds |

**Rule: Zero direct peer-to-peer edges among sub-tier 2 members.** leo-pm does not talk to leo-design, leo-eng does not talk to leo-design-reviewer, etc. All internal product team communication goes through leo-head-of-product.

## Dependency Mismatches (to break / fix)

### M1 — Missing leo-head-of-product → product-leo-pm-reviewer (directs)
PM reviewer must be directed by the leo-head-of-product like every other sub-tier 2 member. Add edge `leo-head-of-product → product-leo-pm-reviewer` labeled "directs".

### M2 — Missing product-leo-pm-reviewer → leo-head-of-product (reports when done)
PM reviewer reports to leo-head-of-product, not to PM. Add edge `product-leo-pm-reviewer → leo-head-of-product` labeled "reports when done".

### M3 — leo-ctpo mislabeled as Layer 3
leo-ctpo is Tier 2, not Layer 3. Change all labels from "Layer 3 — Tech Lead" to "Tier 2 — Tech Lead".

### M4 — Direct peer-to-peer edges among sub-tier 2
Zero `product-* → product-*` edges allowed. Every sub-tier 2 member reports to leo-head-of-product only. Break any direct edges (e.g. leo-design→leo-design-reviewer, leo-eng→leo-eng-reviewer).

### M5 — leo-pm-reviewer skill missing
Create `leo-product-pm-reviewer` skill with lane `leo-product-pm-reviewer-prd-review`. PM reviewer shares no skills with PM; output is audit reports consumed by PM.

### M6 — use-case-flowchart.html not updated
Workflow edges must route through leo-head-of-product as the communication hub.

### M7 — ARCHITECTURE.md not updated
Still reflects old Layer 2/3/4 structure. Update to the tiered model with leo-head-of-product as sole Layer 3 hub.

## Verification Checklist

- [ ] Zero direct peer-to-peer edges among sub-tier 2 members
- [ ] leo-ctpo is Tier 2 (zero "Layer 3 — Tech Lead" references)
- [ ] leo-head-of-product is sub-tier 1
- [ ] All 6 sub-tier 2 members are labeled sub-tier 2
- [ ] product-leo-pm-reviewer node added with edges (reports when done + directs)
- [ ] Three sub-regions added for PM, Design, Eng sub-teams
- [ ] use-case-flowchart.html updated with leo-head-of-product routing
- [ ] ARCHITECTURE.md updated
- [ ] `bash tests/run.sh` passes with no new failures vs clean-main baseline
