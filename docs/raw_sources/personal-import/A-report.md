# Import A report: CLAUDE.md + rules/plannix.md

Skills: EP = engineering-principles, DV = debugging-and-verification, GR = git-and-release-workflow, AW = agent-working-style.
Result: 91 rules ported, 0 dropped, 3 ported with trimmed machine detail (marked *).

## Branch & Release Flow
| Rule | Location |
|---|---|
| Check PR base, verify with gh pr view | GR / Branch and release flow |
| Promotion PRs staging to master; merge only when told | GR / Branch and release flow |
| Wait for CI; drafts skip tier 1* (workflow filename generalized) | GR / Branch and release flow |
| Back-port after every staging merge | GR / Branch and release flow |
| Check every worktree before merge work | GR / Branch and release flow |
| Dirty primary tree does not block back-port (temp worktree recipe) | GR / Branch and release flow |
| After merge: delete branches, worktree, kill servers | GR / Branch and release flow |
| Name PRs with a topic | GR / Branch and release flow |
| Keep PR descriptions true | GR / Branch and release flow |

## Learnings capture
| Rule | Location |
|---|---|
| Never suggest check-learnings | EP / Learnings capture |
| Offer /guidelines-opportunity | EP / Learnings capture |

## Token discipline
| Rule | Location |
|---|---|
| Subagent model default Sonnet, never override pins, Opus reserved, minimize fan-out | AW / Token discipline (2 bullets) |
| Narrow reads, never re-read edited file | AW / Token discipline |
| Estimate cost, offer cheaper option | AW / Token discipline |
| Suggest /clear, /compact | AW / Token discipline |

## Git safety
| Rule | Location |
|---|---|
| Absolute paths, git -C, pnpm -C, lead with pwd | GR / Git safety |
| Never add -A/-u; check show --stat | GR / Git safety |
| Before destructive git verify | GR / Git safety |
| No stash for clean checks (incl. lint-staged) | GR / Git safety |
| Exit code through pipe/echo trap | GR / Git safety (cross-ref in DV) |

## Debugging discipline
| Rule | Location |
|---|---|
| Hypotheses before edits | DV / Debugging discipline |
| Inspect running system first | DV |
| Time-box | DV |
| Report, then wait (red test exception) | DV |
| Falsify with ground truth | DV |
| Prod tickets logs first | DV |
| Root cause before hotfix | DV |
| Customer report at face value | DV |
| Never claim "doesn't exist" | DV |
| Red before green | DV |

## Polling / Unattended / Parallel
| Rule | Location |
|---|---|
| Never poll with no-op calls | GR / Polling |
| Resolve CI by SHA | GR / Polling |
| Use the CI wait (Linear issue generalized to "ticket")* | GR / Polling |
| Unattended-workflows pointer | AW / Pointers |
| Parallel-agent-dispatch pointer | AW / Pointers |

## Verification standard
| Rule | Location |
|---|---|
| Typecheck/lint/tests before done | DV / Verification |
| UI changes exercised | DV |
| Codemod batches | DV |
| Secrets/SSM account check | DV |
| Sentry/prod env tag | DV |

## Scope
| Rule | Location |
|---|---|
| Plan before code, 5 bullets, wait for go | EP / Plan before code |
| Handoff checkpoint file | EP / Plan before code |
| No feature flags | EP / Plan before code |
| Refactors don't change behavior | EP / Plan before code |
| Refactors stay in module | EP / Plan before code |

## Environment gotchas
| Rule | Location |
|---|---|
| Sentry token path* | AW / Environment gotchas (path replaced by "personal token stored outside the repo") |
| zsh quoting/arrays | AW |
| Confirm Storybook/dev port per worktree | AW |
| Playwright MCP lock | AW |
| Install skills at user level, npx skills find | AW |
| No inline copy in components | EP / Code style |
| Disabled plugin skills* (index path made generic) | AW / Disabled plugin skills |

## General principles
| Rule | Location |
|---|---|
| Working agreement (5: assumptions, ask when ambiguous, definition of done, tests, small vs large) | EP / Working agreement |
| Code style (3) | EP / Code style |
| OOP (7) | EP / Object-oriented leo-design |
| Architecture (3) | EP / Architecture |
| Simplicity and scope (5) | EP / Simplicity and scope |
| Surgical changes (7) | EP / Surgical changes |
| "Project rules override these" | EP / header line |

## rules/plannix.md
| Rule | Location |
|---|---|
| Zod .nullable() | EP / Project-specific defaults |
| Preserve wire contracts | EP / Project-specific defaults |
| No barrel self-imports | EP / Project-specific defaults |
| Files stay in module | EP / Project-specific defaults |
| Construct repos inside module, sealed facades | EP / Project-specific defaults |
| pnpm store prune advice | EP / Project-specific defaults |

## Always-loaded proposal for rules/core.md (<=500 B)
1. Plan in 5 bullets and wait for "go" before code.
2. State root-cause hypotheses before fixing any bug; report, then wait.
3. Never claim done without running the project's documented checks.
4. Absolute paths and explicit staging only; never git add -A or stash for checks.
5. Surgical changes: touch only what the request requires.
6. No feature flags or speculative abstractions unless asked.
