---
name: leo-ctpo-dependencies
description: Use when you meet "the `<alias>` dependency" in the leo-ctpo plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin.
---

# leo-ctpo dependencies

This plugin refers only to itself. Where it needs another module, its skills and agents say "the `<alias>` dependency", and this skill is the single entry point that defines each alias. The composition of all modules is in `leo-composition-root`.

## Dependencies
| Alias | Module | Resolves to | Need |
|---|---|---|---|
| `branch-workflow` | `leo-platform` | skill `leo-platform-git-flow-release` | optional |
| `bug-diagnosis` | `leo-qa` | skill `leo-qa-debug-bug-fix-verification` | optional |
| `code-reviewer` | `leo-product` | agent `leo-eng-reviewer` | optional |
| `coder` | `leo-product` | agent `leo-eng` | optional |
| `data-migration` | `leo-platform` | skill `leo-platform-persisted-schema-migration` | optional |
| `design-critique` | `leo-product` | skill `leo-product-design-reviewer-critique-review` | optional |
| `developer-experience` | `leo-dev-ex` | agent `leo-dev-ex` | optional |
| `docs-policy` | `leo-librarian` | skill `leo-librarian-docs-governance` | optional |
| `maintainer` | `leo-prod-ops` | agent `leo-product-maintain` | optional |
| `pipeline-repair` | `leo-qa` | skill `leo-qa-ci-failure-fixer` | optional |
| `platform-operator` | `leo-platform` | agent `leo-platform` | optional |
| `product-hub` | `leo-product` | agent `leo-head-of-product` | optional |
| `product-manager` | `leo-product` | agent `leo-pm` | optional |
| `quality-assurance` | `leo-qa` | agent `leo-qa` | optional |
| `quality-gate` | `leo-qa` | skill `leo-qa-sign-off` | optional |
| `repo-vocabulary` | `leo-constitution` | skill `leo-constitution-repo-concepts` | required |
| `role-playing` | `leo-soft-skills` | skill `leo-soft-skills-impersonate-role` | optional |
| `security-assurance` | `leo-security` | agent `leo-security` | optional |
| `security-gate` | `leo-security` | skill `leo-security-sign-off` | optional |
| `spec-driven-coding` | `leo-product` | skill `leo-product-eng-coder-spec-driven` | optional |
| `test-strategy` | `leo-product` | skill `leo-product-eng-test-architecture-rules` | optional |
| `wiki-curation` | `leo-librarian` | skill `leo-librarian-curate-wiki` | optional |
| `workflow-fallbacks` | `leo-constitution` | skill `leo-constitution-superpowers-stand-ins` | optional |

## When a dependency is not installed
Optional: say which dependency is missing, skip the step that needs it, and continue. Required: stop the work, report it and ask.

## Keeping this current
Add the alias here first, then use it in text. Remove a row when the last use goes. Do not name another plugin, skill or agent anywhere else in this plugin.
