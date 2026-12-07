# Organigram — Target State (Tiered Org with Team-Lead Routing)

## Tier Model

### Tier 2 — Tech Lead
- `tech-lead` — Routes org-wide roles, impersonates each. Directs all Tier 3 pillars.

### Tier 3 — Siblings under Tech Lead
- `product-team-lead` — Product team orchestrator (sub-tier 1 inside product team)
- `product-qa` — Independent verification, sign-off gate
- `product-platform` — Ship, promote, CI/CD, git flow, back-port, SST ops
- `product-operate` — Triage, Dependabot, Sentry, live product ops

### Layer 1 — Base (no deps)
- `core-plugin` — Core + FCIS

### User-Only Commands
- `commands` — User-invoked entry points

## Inside Product Team (sub-hierarchy under product-team-lead)

### Sub-tier 1: product-team-lead
- `product-team-lead` — Sole communication hub for product team. Directs all sub-tier 2 members. Receives reports from all sub-tier 2 members.

### Sub-tier 2 — Sibling sub-teams (all report to product-team-lead only)

**PM sub-team:**
- `product-pm` — PM orchestrates product team. Reports to product-team-lead.
- `product-pm-reviewer` — Sidecar PRD quality review. Shares no skills with PM. Reports to product-team-lead.

**Design sub-team:**
- `product-design` — Canvas, UI motion, UX. Shares design skills with design-reviewer. Reports to product-team-lead.
- `product-design-reviewer` — Design critique review. Shares design skills with designer. Reports to product-team-lead.

**Eng sub-team:**
- `product-eng` — Writes code, fixes own CI failures. Shares eng skills with eng-reviewer. Reports to product-team-lead.
- `product-eng-reviewer` — Sidecar: checks conventions, shares eng skills. Reports to product-team-lead.

## Edges

### Tech-lead directs (Tier 2 → Tier 3)
| From | To | Label |
|------|-----|-------|
| tech-lead | product-team-lead | directs |
| tech-lead | product-qa | directs |
| tech-lead | product-platform | directs |
| tech-lead | product-operate | directs |

### Sub-tier 2 → Sub-tier 1 (reports when done)
| From | To | Label |
|------|-----|-------|
| product-pm | product-team-lead | reports when done |
| product-pm-reviewer | product-team-lead | reports when done |
| product-design | product-team-lead | reports when done |
| product-design-reviewer | product-team-lead | reports when done |
| product-eng | product-team-lead | reports when done |
| product-eng-reviewer | product-team-lead | reports when done |

### Sub-tier 1 → Sub-tier 2 (directs)
| From | To | Label |
|------|-----|-------|
| product-team-lead | product-pm | directs |
| product-team-lead | product-pm-reviewer | directs |
| product-team-lead | product-design | directs |
| product-team-lead | product-design-reviewer | directs |
| product-team-lead | product-eng | directs |
| product-team-lead | product-eng-reviewer | directs |

### Base layer
| From | To | Label |
|------|-----|-------|
| core-plugin | tech-lead | feeds |
| core-plugin | commands | feeds |

**Rule: Zero direct peer-to-peer edges among sub-tier 2 members.** pm does not talk to design, eng does not talk to design-reviewer, etc. All internal product team communication goes through product-team-lead.

## Dependency Mismatches (to break / fix)

### M1 — Missing team-lead → product-pm-reviewer (directs)
**Fixed:** Edge `product-team-lead → product-pm-reviewer` (`directs`, edge key 15) added to dependency-map.html.

### M2 — Missing product-pm-reviewer → product-team-lead (reports when done)
**Fixed:** Edge `product-pm-reviewer → product-team-lead` (`reports when done`, edge key 14) added to dependency-map.html.

### M3 — pm-reviewer node not in chart
**Fixed:** `product-pm-reviewer` node added at (170, 288) inside PM sub-team region (subregion 2a).

### M4 — tech-lead was incorrectly labeled Layer 3
**Fixed:** tech-lead region, node, and labels all changed from "Layer 3 — Tech Lead & Product Team Lead" to "Tier 2 — Tech Lead".

### M5 — product-team-lead was incorrectly labeled Layer 3
**Fixed:** product-team-lead node now says "Tier 3 — Product team · sub-tier 1".

### M6 — Sub-tier 2 members lacked tier labels
**Fixed:** product-pm, product-design, product-design-reviewer, product-eng, product-eng-reviewer, product-pm-reviewer all now say "Tier 3 — Product team · sub-tier 2 · <sub-team>".

### M7 — No sub-regions for sub-teams
**Fixed:** Three sub-regions added inside product team region:
- Subregion 2a: PM + PM Reviewer (x=20, y=268, w=340, h=100)
- Subregion 2b: Design + Design Reviewer (x=20, y=372, w=340, h=100)
- Subregion 2c: Eng + Eng Reviewer (x=370, y=372, w=320, h=100)

### M8 — Direct peer-to-peer edges among sub-tier 2
**Fixed:** Zero `data-edge-from="product-*" data-edge-to="product-*"` direct edges remain (excluding via product-team-lead).

### M9 — QA, platform, operate labels
**Status:** Correct — these are Tier 3 siblings under tech-lead, not inside product team sub-hierarchy. Labels remain "Layer 3 — QA", "Layer 3 — Platform / DevOps", "Layer 3 — Product Operate / SRE".

### M10 — use-case-flowchart.html not updated
**Pending:** The use-case-flowchart.html still shows workflow edges that do not reference product-team-lead as the communication hub.

### M11 — ARCHITECTURE.md not updated
**Pending:** ARCHITECTURE.md still reflects old structure.

## Verification Checklist

- [x] Zero direct peer-to-peer edges among sub-tier 2 members
- [x] tech-lead is Tier 2 (zero "Layer 3 — Tech Lead" references)
- [x] product-team-lead is sub-tier 1
- [x] All 6 sub-tier 2 members are labeled sub-tier 2
- [x] product-pm-reviewer node added with edges (reports when done + directs)
- [x] Three sub-regions added for PM, Design, Eng sub-teams
- [ ] use-case-flowchart.html updated with team-lead routing
- [ ] ARCHITECTURE.md updated
- [ ] `bash tests/run.sh` passes with no new failures vs clean-main baseline
