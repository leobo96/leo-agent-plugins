# Release documentation coverage map

Distilled from gstack (MIT) `document-release`; a rewrite, not a copy. Use after a change ships, to find what the docs now miss. It audits; it never generates pages.

1. **Extract public-surface changes from the diff:** new exports, commands, flags, config options, endpoints, env vars, feature flags, user-facing capabilities; renamed or removed surface.
2. **Map coverage per item** across the four documentation kinds (Diataxis):
```
entity        reference  how-to  tutorial  explanation
/new-command  yes        no      no        no
--new-flag    yes        yes     no        no
```
   - **Reference:** facts, options, API tables. **How-to:** task-oriented steps. **Tutorial:** a walkthrough for newcomers. **Explanation:** why it works this way (decisions, rationale).
3. **Gaps:** zero coverage is critical debt; reference-only is common debt. Report both in the PR body. Suggest writing the missing pages as follow-up; do not auto-generate them.
4. **Diagram drift:** extract entity names from ASCII and Mermaid diagrams in the docs, cross-check against the diff, and flag renamed, split, removed or moved entities. Advisory only: diagrams need human judgment to edit.
5. **Factual audit:** read each affected doc in full before editing; fix statements the diff made false; every edit gets a one-line summary.

## Rules
- Never delete or regenerate changelog entries; polish wording only. Never bump a version silently: ask, even when already bumped (check it covers the full scope).
- Every doc file stays reachable from the README or the agent instructions file.
- Voice: friendly and user-forward, written for a smart person who has not seen the code.
