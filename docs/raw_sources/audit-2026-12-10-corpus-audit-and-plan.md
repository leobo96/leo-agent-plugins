# Corpus audit and change plan (2026-12-10)

Scope: all 13 plugin folders under `plugins/` (244 SKILL.md files incl. 16 admin command aliases, 14 agents), root docs, `tests/`, `scripts/`, `docs/`. Method: ran `tests/run.sh` (787 pass, 4 fail), then scripted cross-checks (manifests vs marketplace, eval folders vs skills, stale names, doc vs tree). Read-only; nothing was changed except this file. Findings are marked **verified** (command output seen) or **to check** (suspected, not yet confirmed).

## Findings

### A. Broken now (red tests / drift)
1. **Leftover `plugins/leo-soft-skills/`** (verified). Untracked, holds only an ignored `evals/results/` dir, left over from the #162 merge into `leo-shared`. It causes all 4 test failures: no Hermes `plugin.json`, not in the composition root, no dependencies skill, no registry row. Fix: delete the folder (local cleanup, nothing tracked).
2. **Marketplace version drift** (verified). `.claude-plugin/marketplace.json` lags the plugin manifests for `leo-dev-ex` (0.4.3 vs 0.4.4), `leo-platform` (0.4.4 vs 0.4.5), `leo-qa` (0.6.4 vs 0.6.5), `leo-security` (0.3.4 vs 0.3.5). No test catches it, so installs from the marketplace see stale versions. Fix: sync, and add a test (marketplace version equals `plugin.json` equals `.claude-plugin/plugin.json`).
3. **Misnamed eval folders** (verified). `plugins/leo-dev-ex/evals/cut-text`, `plugins/leo-platform/evals/ship`, `plugins/leo-product/evals/zod` do not match their skills (`leo-dev-ex-cut-text`, `leo-platform-ship`, `leo-product-eng-zod-schema-rules`), the layout set in #153. Probably not run by `27-skill-evals.sh`. Fix: rename, then confirm they run (to check: whether the runner currently skips them).

### B. Inconsistencies in docs
4. **ARCHITECTURE.md tier table is stale** (verified). It says `leo-librarian` and `leo-guardians` "Depend only on `leo-shared`"; #168 made guardians independent and the registry-only change moved dependencies to the registry. The table also omits `leo-dev-ex`, `leo-admin`, `leo-adapters`, `leo-registry`, `leo-shared`. Fix: regenerate the table from `modules.md` and make it point at the registry instead of restating dependencies.
5. **Empty `CLAUDE.md` and `AGENTS.md`** (verified, 25 bytes: `# Repo` and `## Orchestrator` with nothing under it). The repo that ships the orchestrator has none of its own repo keys, and the session hook has nothing to read. Fix: decide whether to fill with this repo's values (base branch `main`, no CI, merge own PRs, test command `bash tests/run.sh`) or document that it is intentionally empty. Needs your call.
6. **Stale plugin names in `docs/raw_sources/`** (verified: `leo-router`, `leo-composition-root`, `leo-constitution`, `leo-personal`, `leo-admin-commands`, `leo-soft-skills` appear in about 20 files, including `skills.md`, `layout.md`-adjacent docs and the wiki `index.html`). Most are historical plans, which is fine, but `skills.md` is a reference (a test requires it to list every skill) and the wiki index is public-facing. Fix: update `skills.md` and `docs/wiki/index.html`; mark the old plans with a "superseded" header rather than rewriting them.
7. **`.claude/settings.local.json` mentions old names** (verified). Local, untracked-ish; clear when convenient.
8. **Tracked file with "worktrees" in the path** (`leo-platform-git-flow-release/references/worktrees-and-ci.md`). This is legitimate, not a stray; no action. A separate stale git worktree `.claude/worktrees/refolder-skill-evals` (branch `worktree-refolder-skill-evals`, still has the pre-rename plugin tree) is ignored but still registered: remove with `git worktree remove` once its branch is confirmed merged (to check).

### C. Optimization opportunities
9. **Size concentration** (verified). `leo-product` is 1.79 MB of 2.16 MB total (83%). Large pieces are vendored vendor docs: `leo-product-eng-email/references/resend-*.md` (35 KB, 24 KB), `react-email-patterns.md` (22 KB), `leo-dev-ex-analytics-tracking-audit/references/posthog-node-*.md` (29 KB, 25 KB, plus four `basic-integration-*` and `example` files). These are read only on demand, so runtime cost is low, but they go stale and duplicate what Context7 serves. Options: keep and add a "last synced" header, or replace with a pointer to Context7 and keep only the repo-specific rules. Recommended: add the header and a refresh note; consider trimming `posthog-node-node.md` and `posthog-node-posthog-node.md` if they overlap (to check, not diffed).
10. **`leo-product` is 37 skills in one plugin** (verified count). Always-on description cost for a session is about 37 skills x about 300 chars. Candidates to split: `design-*` (10) and `eng-*` (17) into two plugins so a repo that only needs backend rules does not load design skills. Cost: another dependency row and manifest; moderate benefit. Recommended: decide after measuring per-session description load (see 11).
11. **Description budget not measured per plugin** (to check). The test caps one description at 300 chars and one SKILL.md at 9.5 KB, but nothing caps the total always-loaded description text per plugin. Add a report line to the tests (sum of descriptions per plugin) so growth is visible.
12. **Admin command aliases** (verified). 16 near-identical alias SKILL.md files (about 850 bytes each, 12 KB total), each one a pointer to a real skill. Cheap, but a generator exists (`leo-dev-ex-command-to-skill-alias`); confirm they are generated by script rather than hand-kept so they cannot drift from their target's description (to check).
13. **Plugin manifest duplication** (verified). Every plugin carries `plugin.json` at the root and again in `.claude-plugin/plugin.json` (Hermes vs Claude). Versions currently agree, but a test should assert equality (rolls into item 2).
14. **Skills missing from the loaded skill list in this session** (to check). `leo-dev-ex-add-skills-to-organization` and `leo-dev-ex-add-skills-to-organization` exist in the repo but did not appear in this session's available-skills list: likely an out-of-date installed plugin cache, not a repo defect.

### D. Not found
Frontmatter: every SKILL.md has a description and a `name` equal to its folder. No duplicate reference files by content hash. Evals exist for every skill folder except as noted in item 3.

## Change plan (proposed PR split; all small, none touches behavior)

| # | PR | Contents | Risk | Verify |
|---|----|----------|------|--------|
| 1 | Cleanup | Delete `plugins/leo-soft-skills/` (untracked); remove stale worktree after confirming merge | none | `bash tests/run.sh` goes to 0 failures |
| 2 | Manifest sync + test | Sync the 4 marketplace versions; new test: marketplace = root = `.claude-plugin` version per plugin | low | tests |
| 3 | Eval folder renames | `git mv` the 3 eval folders to the skill names; confirm `27-skill-evals.sh` runs them | low | eval run for those 3 skills (single-skill run) |
| 4 | Docs refresh | Regenerate ARCHITECTURE tier table from `modules.md`; update `skills.md` and wiki index; "superseded" header on old plans; changelog entry | low | tests 20, 23 |
| 5 | Repo keys (your decision) | Fill `CLAUDE.md`/`AGENTS.md` Orchestrator keys, or document empty | low | tests 19, 28 |
| 6 | Optimization (optional, later) | Description-load report per plugin; vendored-doc sync headers; decide on a `leo-product` split | medium for the split | measure first |

Order: 1, 2, 3 can ship in any order or as one PR; 4 after 3; 6 only after you choose.

## Open questions for you
- Item 5: fill the repo orchestrator keys, or leave empty on purpose?
- Item 10: worth splitting `leo-product` (design vs eng), or leave until the description-load number says so?
- Go-ahead to implement PRs 1 to 4 as one draft PR (tier M, no subagents)?

## Decisions (2026-12-10)
- Implementation of PRs 1-4: not yet (plan only, no edits).
- Item 5: fill `CLAUDE.md`/`AGENTS.md` with this repo's values (base branch `main`, no CI, merge own PRs, test command `bash tests/run.sh`).
- Item 10: measure per-plugin description load first, then decide on the `leo-product` split.

## Trim opportunities (added 2026-12-10)

Measured plugin bytes (excluding ignored `evals/results/`): references 1.67 MB (about 63%), SKILL.md 364 KB, other (assets, templates, scripts) 762 KB, hooks/lint 93 KB, evals 55 KB, agents 44 KB. `docs/raw_sources` is 2.6 MB, `docs/wiki` 600 KB.

Cost model: what loads every session is only the descriptions (about 27.8 KB, about 7k tokens, 244 skills, longest 292 chars, cap 300) plus the agent file of whichever role runs (`leo-ctpo.md` 9.9 KB, about 1,470 words, loaded for every orchestrated session). References, assets and docs cost nothing until read. So trimming `references/` saves repo size and staleness, not session tokens; the session-token levers are descriptions and agent files.

### Session-token levers (real runtime savings)
T1. **Descriptions, 27.8 KB** (verified). Many sit at 270-292 of 300 chars. Trim target about 200 chars average (about 25% off, about 2 KB, about 0.5k tokens per session). Use `leo-dev-ex-cut-text`; each must keep its "Use when ..." trigger. Low payoff, low risk; do only if tests 22 and skill evals stay green.
T2. **`leo-ctpo.md` agent, 9.9 KB** (verified). Largest agent file and the only one paid on every orchestrated session. It restates routing, tier and budget rules that already live in `leo-shared-routing/references/` (tiers, plan-route-brief, agent-budget, review). Fold the duplicated bullets into pointers; target about 6 KB (about 1k tokens/session). Needs care: tests 29, 33, 36 grep this file (to check each assertion before cutting).
T3. **12 `*-dependencies` skills, 16 KB** (verified). Same table shape; they differ only in the alias rows. Only read on demand, but 12 descriptions load every session. Option: one shared dependencies skill with per-plugin sections in `leo-registry`; blocked by the registry-only design and tests 33/34, so treat as design change, not a trim (tier L). Recommend skip.
T4. **Admin command aliases, 16 files, 12 KB** (verified). Descriptions are short (457 chars total for those matched by my filter, so cheap). Skip.

### Repo-size levers (no runtime saving)
T5. **Vendored vendor docs, about 195 KB** (verified sizes). `leo-product-eng-email/references` (19 files; `resend-send-email-single-email-examples.md` shares 60% of its lines with `-best-practices.md`: merge or drop one), `posthog-node-*` (9 files, about 120 KB, plus `mixpanel.md`). Both are third-party docs obtainable from Context7. Keep only the repo-specific rules and the index rows already in `SKILL.md`, with a "refresh via Context7" line. Caveat: my "unreferenced" scan flagged 23 files (196 KB) by exact filename, but `SKILL.md` references most via shorthand (`resend-send-email-*`), so none is a proven orphan; check each against its index row before deleting.
T6. **`prd-page.template.html` 38 KB** (verified; loads Google Fonts by URL, not embedded). Only read by `build-page.md`; leave, but check it for dead CSS (to check).
T7. **Wiki fonts 252 KB** (`source-serif-4-*.woff2`, verified in use by `leo-build-wiki-viewer.py`). Keep; if the italic (130 KB) is unused in the built viewer it could go (to check).
T8. **Other big, legit references** (`mobile-native.md` 22 KB, `sweep-method.md` 21 KB, `foundations.md` 17.6 KB, `better-auth-security.md` 16.5 KB, `modules.md` 21 KB): run `leo-dev-ex-cut-text` for fact-preserving shortening; expect about 10-20% each, about 15-25 KB total.
T9. **`docs/raw_sources` 2.6 MB**: old plans and specs (`plugin-reorganization-plan.md`, `REORGANIZATION_PROPOSAL.md`, `ORGANOGRAM_TARGET_STATE.md`, `role-mismatch-audit-plan.md`, dated superpowers plans/specs, `dependency-map/*.json`, `personal-import`) are historical, already in git history. The docs policy says every produced doc is a source of truth, so archive under `docs/raw_sources/archive/` rather than delete; do not touch without the librarian's rules (to check).
T10. **Eval results** are gitignored; local `plugins/*/evals/results/` dirs can be cleared (local only).

### Ranking by payoff / risk
1. T2 (session tokens, medium risk because tests grep the agent) 2. T5 (about 100 KB repo, low risk) 3. T1 (about 0.5k tokens/session, low) 4. T8 (about 20 KB, low) 5. T9 (archive, low) 6. T3 skip.

### Added to the change plan
PR 6 becomes: description-load report (measure), T1, T2, T5, T8. PR 7 (docs only): T9 archive. T3 not planned. Nothing is implemented; same "not yet" status.

## Outcome (implemented in the umbrella PR)
Done: items 1-6 (PRs: cleanup + manifest sync + version test + eval renames; docs refresh + repo keys), T2 in a reduced form.
- **T2 corrected:** `leo-ctpo.md` is already tight and its rules 0-5 are policy, not copies; only the brief-report sentence was duplicated in `leo-shared-routing/references/plan-route-brief.md`. Cut it for a pointer: 9.9 KB to 9.7 KB (about 150 bytes), not the 6 KB estimated. `leo-ctpo` 0.9.1.
- **Side effect found:** setting `Base branch: main` in `AGENTS.md` replaces the default protected-branch set (`staging|dev|develop`) for this repo, which broke 3 force-push guard tests that depended on that default; they now run in a repo with no values.
- **Skipped on purpose:**
  - T1 (descriptions): about 0.5k tokens per session saved against a risk of changing skill triggering and the "fires" evals; not worth it without an eval run.
  - T5 (vendored docs): the posthog files carry upstream MIT provenance and are routed by `posthog-node-integration.md`; the email files are indexed by shorthand in `SKILL.md`. Deleting or merging them needs a per-file check against its index row; not done blind.
  - T8 (shorten big references) and T9 (archive old plans): archive moves would break links in other docs and the docs policy treats raw_sources as source of truth; left for a separate, test-backed pass.
  - T3: design change, as planned.
