# Placement criteria

Score each skill on these, in order. Cite the evidence (a line from the skill) for each.

| Criterion | Signal | Points at |
|---|---|---|
| Name prefix | `leo-<plugin>-...` already in the name | that plugin |
| Lane | builds features or fixes bugs; ships, promotes, infra; tests and sign-off; error and dependency triage; improves skills and rules; docs and wiki; manager habits | product / platform / qa / prodops / dev-ex / librarian / soft-skills |
| Actor | the agent that would run it (coder, reviewer, designer, PM, release, QA) | the plugin that owns that agent |
| Trigger | agent-only, or user-invoked (`disable-model-invocation: true`) | agent-only skills attach to an agent's `skills:`; user-invoked ones need an alias command |
| Tools and effects | edits product code, touches infra or release, reads trackers, edits skills | product / platform / prodops / dev-ex |
| Neighbours | existing skills in the candidate plugin covering the same topic | the plugin with the closest neighbours |
| Vocabulary | product names in a generic skill (see the `leo-constitution` module (repo-concepts)) | flag it; the skill may be repo-specific and belong in the repo, not a `leo-*` plugin |

Conflict triggers: two plugins within one criterion of each other; lane and actor disagree; the skill has two distinct jobs (propose a split).

Vendoring triggers (third-party skill): foreign author or license; `name` differs from the folder; description lacks `Use when`; product names in a generic skill. Decide fold vs new skill: fold when an existing skill in the home plugin already covers the topic (the third-party content becomes a `references/` doc, concepts not product names, per the `leo-constitution` module (repo-concepts)); otherwise a new skill renamed to the convention. Both options go to ask-user when close.
