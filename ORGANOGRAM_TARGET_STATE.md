# Organigram — Target State (Layer 3 team-lead routing)

## Layers

### Layer 1 — Base (no deps)
- `core-plugin` — Core + FCIS. Only Layer 1 node.

### Layer 3 — Tech Lead & Product Team Lead
- `tech-lead` — Routes org-wide roles, impersonates each. Directs all Layer 3 pillars.
- `product-team-lead` — Product trio orchestrator. Sole communication hub for product team.

### Layer 3 — Product team (PM, Design, Design-reviewer, Eng, Eng-reviewer)
- `product-pm` — Idea → PRD → Tracker work.
- `product-design` — Design UI, motion rules, prototype, user journey, UX rules.
- `product-design-reviewer` — Design critique review. Shares design skills with designer.
- `product-eng` — Coder, routing rules, DDD/CQRS, backend, frontend, components, scaffold, serverless, TS, Zod.
- `product-eng-reviewer` — Convention audit, frontend load speed. Shares eng skills with eng.

### Layer 3 — QA (independent verification)
- `product-qa` — Debug/bug-fix verification, test architecture rules, test suite audit, QA sign-off. Independent; never writes code, never merges.

### Layer 3 — Platform / DevOps
- `product-platform` — Ship, promote, CI/CD, git flow, back-port, SST ops. Release & Infra.

### Layer 3 — Product Operate / SRE
- `product-operate` — Triage, Dependabot, Sentry, live product ops.

### User-Only Commands
- `commands` — User-invoked entry points.

## Edges

### Tech-lead directs (Layer 3 → Layer 3)
| From | To | Label |
|------|-----|-------|
| tech-lead | product-team-lead | directs |
| tech-lead | product-qa | directs |
| tech-lead | product-platform | directs |
| tech-lead | product-operate | directs |

### Product team reports to team-lead (Layer 3 → Layer 3)
| From | To | Label |
|------|-----|-------|
| product-pm | product-team-lead | reports when done |
| product-design | product-team-lead | reports when done |
| product-design-reviewer | product-team-lead | reports when done |
| product-eng | product-team-lead | reports when done |
| product-eng-reviewer | product-team-lead | reports when done |

### Team-lead distributes to product team (Layer 3 → Layer 3)
| From | To | Label |
|------|-----|-------|
| product-team-lead | product-design | directs |
| product-team-lead | product-design-reviewer | directs |
| product-team-lead | product-eng | directs |
| product-team-lead | product-eng-reviewer | directs |

### Base layer
| From | To | Label |
|------|-----|-------|
| core-plugin | tech-lead | feeds |
| core-plugin | commands | feeds |

**Rule: Zero direct peer-to-peer edges among Layer 3 members.** Every Layer 3 → Layer 3 edge either goes **to** product-team-lead (`reports when done`) or **from** product-team-lead (`directs`). No Layer 3 node talks to another Layer 3 node directly.

## Dependency Mismatches (to break / fix)

### M1 — Missing team-lead → product-pm (directs)
**Current:** `product-pm → product-team-lead` (`reports when done`) exists, but no reverse `product-team-lead → product-pm` (`directs`).
**Fix:** Add `product-team-lead → product-pm` edge labeled `directs`. PM is part of the product team and must be directed by the team-lead like all other members.

### M2 — pm-reviewer skill not yet created
**Current:** `leo-product-pm-reviewer` skill directory exists but SKILL.md needs to be committed; skill not referenced anywhere.
**Fix:** Skill `leo-product-pm-reviewer` created at `plugins/leo-product/skills/leo-product-pm-reviewer/SKILL.md` with lane `leo-product-pm-reviewer-prd-review`. PM reviewer shares no skills with PM (it's oversight only — audits PRD quality, never writes code). Reports verdict to `product-team-lead` when review complete.

### M3 — No pm-reviewer node in dependency-map.html
**Current:** The dependency-map chart has no `product-pm-reviewer` node.
**Fix:** Add `product-pm-reviewer` node inside Layer 3 product team region, with edge `product-pm-reviewer → product-team-lead` (`reports when done`) and `product-team-lead → product-pm-reviewer` (`directs`).

### M4 — ci-failure-fixer responsibility
**Current:** `leo-product-eng-ci-failure-fixer` sits in `leo-product-eng`.
**Status:** Correct — coder fixes own CI failures. No change needed.

### M5 — convention-audit + frontend-load-speed in eng-reviewer
**Current:** `leo-product-eng-reviewer-convention-audit` and `leo-product-eng-reviewer-frontend-load-speed` sit in `leo-product-eng-reviewer`.
**Status:** Correct — eng-reviewer checks conventions, shares eng skills. No change needed.

### M6 — pr-hygiene-gate + preflight-checks in eng
**Current:** `leo-product-eng-pr-hygiene-gate` and `leo-product-eng-preflight-checks` sit in `leo-product-eng`.
**Status:** Correct — coder-run checks before starting work / before opening PR. No change needed.

### M7 — design-reviewer-critique-review in design-reviewer
**Current:** `leo-product-design-reviewer-critique-review` sits in `leo-product-design-reviewer`.
**Status:** Correct — design-reviewer shares design skills. No change needed.

### M8 — QA plugin still has orphaned skills?
**Current:** `leo-product-qa` plugin exists. Verify it only contains independent verification skills (debug-bug-fix-verification, test-architecture-rules, test-suite-audit, qa-sign-off) and does NOT contain convention-audit or frontend-load-speed.
**Status:** Need to verify. If convention-audit or frontend-load-speed are still in leo-product-qa, they must move to leo-product-eng-reviewer.

### M9 — No Layer 2 / Layer 4 labels remain
**Current:** All Layer 2 and Layer 4 references have been removed from dependency-map.html.
**Status:** Complete — zero matches for `Layer [24]` in the file.

### M10 — tech-lead → product-team-lead duplicate edge
**Current:** Exactly one `tech-lead → product-team-lead` edge remains (edge key 1).
**Status:** Complete — duplicate edge key 2 was removed.

### M11 — use-case-flowchart.html not updated for team-lead routing
**Current:** The use-case-flowchart.html still shows workflow edges (entry-points → prd → tracker-work → build-test → ...) that do not reference product-team-lead as the communication hub.
**Fix:** Add `product-team-lead` as a node in the use-case-flowchart with edges showing that all product team workflow passes through team-lead for reporting/directs.

### M12 — ARCHITECTURE.md not updated
**Current:** ARCHITECTURE.md still reflects old structure.
**Fix:** Update ARCHITECTURE.md to describe the new Layer 3 organigram with team-lead as sole Layer 3 communication hub.

## Verification Checklist

- [ ] Zero `data-edge-from="product-*" data-edge-to="product-*"` direct peer-to-peer edges (excluding via product-team-lead)
- [ ] Zero `Layer [24]` references on moved nodes
- [ ] Exactly one `tech-lead → product-team-lead` edge (path + context label)
- [ ] `leo-product-pm-reviewer` skill exists with `leo-product-pm-reviewer-prd-review` lane
- [ ] `product-pm-reviewer` node added to dependency-map.html
- [ ] `product-team-lead → product-pm` edge added
- [ ] use-case-flowchart.html updated with team-lead routing
- [ ] ARCHITECTURE.md updated
- [ ] `bash tests/run.sh` passes with no new failures vs clean-main baseline
