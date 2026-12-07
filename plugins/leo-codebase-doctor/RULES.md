# Codebase health analysis principles

Skills in this plugin **produce health reports and scores on existing code**, never production code.

**Read-only boundary.** These skills read git history, test files, analytics schemas, error-monitoring events, session logs and committed conventions. They write reports, scores and findings documents. They never write `.ts`, `.tsx`, `.vue`, `.svelte`, `.css`, `.story`, or any source file a compiler consumes.

## Analysis vocabulary (consumed by leo-design-plugin and leo-coding-plugin)

| Concept | Meaning | Consumed by |
|---|---|---|
| `Test score` | A scored assessment of a test corpus layering and CI speed | `leo-design-plugin` (canvas decisions), `leo-coding-plugin` (test scaffolding) |
| `Conventions violation` | A `file:line` diff against committed conventions | `leo-coding-plugin` (fix PR) |
| `Analytics event plan` | A planned tracking schema and event set | `leo-coding-plugin` (implementation) |
| `Error cluster` | A grouped root-cause hypothesis with evidence | `leo-coding-plugin` (sub-PR fixes) |
| `Dependency drift` | A lockfile/catalog mismatch risk | `leo-coding-plugin` (dependency decisions) |
| `Prompt hygiene` | Session-log prompt candidates for silent defaults | `leo-coding-plugin` (orchestrator edits) |
