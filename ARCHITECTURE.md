# Architecture

Why this repo is shaped the way it is. For *how* to work in it, see
[CONTRIBUTING.md](CONTRIBUTING.md); for the exhaustive file map, see
[docs/raw_sources/layout.md](docs/raw_sources/layout.md).

## The problem this repo solves

One set of coding preferences has to work in many repos, on two agent harnesses, without
drifting. Drift comes from three places:

1. **The same rule, written twice** in two places that disagree.
2. **A rule and the command that implements it** living in one file, so a change to the
   tooling rewrites the rule (and a change to the rule churns the tooling).
3. **A harness-specific detail** (a variable only one harness expands, a path only one
   harness knows) leaking into shared text, so the shared text only works on one machine.

The architecture below is three decisions, one for each.

## Decision 1: policy and mechanism live apart

Every skill is split in two.

| Layer | Where | Holds | Changes when |
|---|---|---|---|
| **Policy** | `skills/<name>/SKILL.md` | When to use the skill, the rules, the consent boundary, the output contract | the *standard* changes |
| **Mechanism** | `skills/<name>/references/*.md`, `skills/<name>/scripts/*` | The commands, the flags, the queries, the ids | the *tooling* changes |

A rule is a statement about what must be true. A mechanism is the thing that does it. The
policy never carries a command; the mechanism never carries a rule.

**Why.** A standard change and a tooling change are different kinds of work, with
different risk, and they should not share a diff:

- Changing the CI policy edits prose. It cannot break the CI tooling, because the tooling
  is not in the file.
- Changing the CI tooling edits code. It cannot silently change what the agent is
  allowed to do, because the rule is not in the file.

It also shrinks what the model reads. `leo-qa-ci-failure-fixer/SKILL.md` went from 9.6 KB to 5.5 KB
when its commands moved to `references/`. The always-loaded part of a skill should carry
the rules, not the shell.

And it makes mechanics testable. A rule cannot be unit-tested; a script can. Moving the
failing-job lookup out of the prompt and into `skills/leo-qa-ci-failure-fixer/scripts/leo-ci-failures.py`
turned an untestable instruction into something with an exit code, three input modes
(`--sha`, `--run`, `--pr`) and verifiable output. The script exits 1 on error, so a
failed query is never read as "green".

**The rule of thumb.** If you can write it as a rule, it belongs in `SKILL.md`. If it is a
command, a flag, a query or an id, it belongs in `references/` or `scripts/`.

**What was rejected.** Keeping the commands inline in `SKILL.md` and hoping the model
runs them correctly: the failure mode is silent and invisible (a mistyped flag, a
pipeline that returns nothing, a job id that is actually a check id). A script fails
loudly and is checked by a test.

## Decision 2: the script lives inside the skill

A skill that needs code puts it in `skills/<name>/scripts/`, not in the plugin's `bin/`.

**Why.** The script then travels with the skill, so its path is relative to the skill
folder — `scripts/<name>.py` — and resolves the same way in every harness. Repo-wide
setup scripts live in `scripts/setup/` (`leo-setup.py`, `leo-install-settings.py`, `leo-link-team-skills.sh`); plugins have no `bin/`.

This is what keeps the payload portable across harnesses. A path built from a
harness-specific variable would have to be written twice.

## Decision 3: one payload, two harnesses

The same plugin directory serves Claude Code and Hermes. Two manifests, one payload.

| File | Claude Code | Hermes |
|---|---|---|
| `.claude-plugin/plugin.json` | the manifest | ignored (Hermes skips `.claude-plugin` as a foreign harness dir) |
| `plugin.json` (plugin root) | ignored | Agent Plugins v1 manifest |
| `skills/<name>/SKILL.md` | the skill | the same skill, namespaced `leo-qa:<name>` |
| `hooks/hooks.settings.json` | the hooks | the same hooks; Claude's event names are translated |
| `agents/*.md` | subagents, or role contracts the lead impersonates | read by the orchestrator, which impersonates or dispatches them |

Both manifests carry the same `name` and `version`; `tests/cases/07-marketplace-manifest.sh`
fails when a plugin lacks the root manifest or the two disagree.

**The invariants that keep one payload working in both:**

- **Frontmatter stays plain.** Line 1 `---`, line 2 `name:`, line 3 `description: Use
  when ...`, then the rest, then `---`. A plain YAML scalar may not contain `": "`, so a
  description with a colon in it is **reworded** (the colon becomes a dash or a comma),
  never quoted: `tests/cases/01` requires the unquoted `description: Use when ...` form,
  and quoting it would fail that check.
- **`allowed-tools` is a comma-separated string**, never a YAML list — Hermes' portable
  validator requires a string.
- **`argument-hint` is quoted** when YAML would read it as a flow sequence (`[watch]`).
- **No harness-only variable in a shared path.** `${CLAUDE_PLUGIN_ROOT}` is Claude Code's
  plugin-root variable; Hermes does not expand it. Use a path relative to the skill
  folder, or a variable both harnesses expand. Both harnesses report the skill's
  directory when the skill loads (Claude Code shows the skill's file path, Hermes reports
  `skill_dir` in the `skill_view` result), so `python3 <skill dir>/scripts/x.py` resolves
  without a harness-specific variable.

**Why not two copies?** A vendored copy of the plugin is already the norm in a target repo
(`.agent-catalog/plugins/<plugin>/`), and it is how the rules reach a repo that does not install
the plugin. Two maintained copies would be a third, worse one.

## Layers

Each plugin is layered by *when* a thing is loaded, and each layer has one home. The full
table is in [docs/raw_sources/layout.md](docs/raw_sources/layout.md); the shape is:

| Layer | When | Where |
|---|---|---|
| Always loaded | every session | the repo's `CLAUDE.md`/`AGENTS.md`, plus the `leo-prereqs.py session` SessionStart hook (`plugins/leo-guardians/hooks/hooks.settings.json`); longer rules live in skills |
| On demand | a skill is invoked | `skills/<name>/SKILL.md` |
| Mechanic | the skill needs it | `skills/<name>/references/`, `skills/<name>/scripts/` |
| Event-driven | SessionStart, PreToolUse, PostToolUse, Stop, UserPromptSubmit | `hooks/` |
| Enforced | on a tool call, lint or test | `plugins/leo-guardians/hooks/guards/`, `plugins/leo-guardians/biome-plugins/` |

A rule has exactly one home (`tests/cases/21`). When two places seem to need the same
rule, one of them is wrong: it is a reference, not a second copy.

## What a skill looks like now

```
skills/leo-qa-ci-failure-fixer/
  SKILL.md                              policy: rules, output contract, guardrails
  references/ci-diagnosis-execution.md  mechanism: the commands, in order
  references/triage-sweep.md            mechanism: the sweep variant
  references/watch.md                   mechanism: the watch-only variant
  scripts/leo-ci-failures.py            mechanism: the failing-job lookup
```

## Consequences to keep in mind

- **A skill's `SKILL.md` must not grow commands.** If it needs one, it needs a
  `references/` file, and the reference owns the command.
- **A script must not carry a rule.** If it needs one, the rule stays in `SKILL.md` and the
  script enforces a decision the policy already made.
- **Renaming the plugin is not a manifest edit.** It also touches the marketplace entry,
  `tests/lib.sh` (the suite points at the plugin folder), the vendored-copy detection in
  `scripts/setup/leo-prereqs.py` and `plugins/leo-guardians/hooks/leo-lib.sh`, and any plugin that depends on it. The
  row in `scripts/leo-renames.tsv` makes the vendored copies in other repos update with
  one script run.
- **The frontmatter constraint is a real constraint.** A colon in a description is not a
  cosmetic problem: it breaks the YAML parse in one harness or fails the repo's own test
  in the other. Reword it.

## Composition root

Plugins are independent units, and a **module is a plugin**. A module refers only to itself.
When one of its skills or agents needs something from another module, it says "the `<alias>`
dependency", and the alias is defined in exactly one place: the registry table in
`leo-registry`. A **capability** alias names an intent another module serves; a **knowledge**
alias names rules the caller loads into its own context. The table maps each alias to the
other module and the interface that serves it, and says whether it is required or optional.

How the modules compose lives in one place, the `leo-registry` plugin
(`plugins/leo-registry/`): for every plugin, its kind (below), what it provides and which
modules it depends on. It is installed with the others so skills and agents can read it at
runtime, and this file does not repeat it (a rule has one home). A test (`tests/cases/33`)
checks that every plugin is described and every alias a plugin uses is defined in the
registry table; `tests/cases/34` checks that every alias resolves to a skill or agent that
exists, that a capability alias into a role module resolves to that role's agent, and that
no plugin outside the registry names another plugin. Exact names stay where the harness
needs them: an agent's `skills:` preload and lanes, the aliases of `leo-admin`, hook
scripts, templates and config values, and the tooling skills of `leo-dev-ex` that operate
on plugins.

## Module kinds and transports

Every module is one of three kinds, declared in its `modules.md` heading — that heading is
the one home of the classification, and test 34 reads it from there.

- **Role** (`leo-ctpo`, `leo-product`, `leo-qa`, `leo-security`, `leo-platform`,
  `leo-prod-ops`, `leo-dev-ex`): **the agent is the interface**. A capability alias into a
  role module names the intent and resolves to the role's agent, never to one of its
  skills; the skills are the role's private implementation, reached through the lanes the
  agent file declares (intent -> skill, so the role picks its own lane). The agent file is
  the contract — scope, lanes, prohibitions, report, handoff; the template is
  [agent-skeletons.md](docs/raw_sources/contributing/agent-skeletons.md) and test 38
  checks every agent file carries it. Several intent aliases may resolve to the same
  agent: the alias stays the rebinding point per capability. `leo-product` is the
  multi-agent case: it has no single facade, the interface is the sub-role's agent
  (`leo-pm`, `leo-design`, `leo-eng`, and their reviewers), and `leo-dev-ex` pairs its
  doer with a read-only reviewer agent.
- **Library** (`leo-shared`, `leo-adapters`, `leo-registry`, `leo-comms`, `leo-admin`,
  `leo-librarian`, `leo-copywriter`, `leo-visual`): no agent facade, fake or otherwise. The interface is
  the skill or port an alias names — a procedure to load, a port to call, a command to
  invoke — and a capability alias into a library module resolves to that skill.
- **Enforced** (`leo-guardians`): hooks and lint rules that act on their own. It exposes
  nothing to call, no alias resolves into it, and it names no other plugin.

The same role interface has **two transports**, chosen for cost and isolation, not for
semantics. **Impersonation** is the default and the in-process call: the lead resolves the
intent through the registry, lane-loads only the lane's skill plus the role's always-on
skills (the `skills:` preload is for a spawned session), adopts the contract, and closes
with the role's report. **Spawning** is the remote call and the motivated exception, only
for independence (a reviewer or gate is never the session that produced the work), real
parallelism, context protection, or a `tools:` restriction the harness must enforce —
impersonation does not inherit it. The protocol, including role-switch hygiene inside one
session, lives in the `role-playing` dependency; test 39 checks every agent that can spawn
points at it or declares it never dispatches.

One consequence for callers: a capability caller declares intent and preconditions, never a
section inside the target — the lane is the role's private choice. Sections stay citable
only through knowledge aliases, where the loaded skill's sections are its interface.

## Org model: tiered roles

The repo's roles follow a tiered organigram. Every role is separate. `leo-ctpo` is Tier 2 and
directs all Tier 3 pillars and the product roles.

### Tiers

| Tier | Role | Responsibility |
|------|------|----------------|
| Tier 1 | `leo-comms` (library) | Handoff notes, team messages and slide decks. Depends only on `leo-registry`; reached through the optional `handoff` and `team-messaging` knowledge aliases. |
| Tier 1 | `leo-librarian` (library) | Docs governance and wiki curation. Depends only on `leo-registry`; its capability aliases resolve to its skills, not to an agent. |
| Tier 1 | `leo-guardians` (enforced) | Session and tool hooks, workflow guards, Biome lint plugins. Independent: no alias resolves into it, no other plugin named. |
| Tier 2 | `leo-ctpo` | Routes org-wide roles, impersonating each by default and spawning only with a stated motivation. Directs Tier 3 pillars. |
| Tier 3 | `leo-qa` | Independent verification, pre-launch sweep, sign-off gate. |
| Tier 3 | `leo-security` | Independent security verification, sign-off gate after QA. Outside `leo-product`, like QA. |
| Tier 3 | `leo-platform` | CI/CD, git flow, SST ops, release & infra. |
| Tier 3 | `leo-prod-ops` | Triage, Dependabot, Sentry, live product ops (`leo-product-maintain` agent). |

### Product team

| Sub-team | Roles |
|----------|-------|
| PM | `leo-pm`, `leo-pm-reviewer` |
| Design | `leo-design`, `leo-design-reviewer`, `leo-design-prototype-builder`, `leo-design-prototype-reviewer` |
| Eng | `leo-eng`, `leo-eng-reviewer` |

`leo-ctpo` reaches each product role directly, one at a time — impersonating it by default,
spawning it when a motivation applies — and each reports back to it.
**Zero direct peer-to-peer edges** exist among product roles: leo-pm never dispatches
leo-design, leo-eng never dispatches leo-design-reviewer, etc.

Outside the tiers: `leo-dev-ex` (role; agent capabilities and codebase health), and the
libraries `leo-shared` (helpers every role uses), `leo-admin` (user-only command aliases),
`leo-registry` (the composition root and repo vocabulary), `leo-adapters` (tracker,
support-inbox and error-monitor ports; depends on nothing, callers reach its ports through
the registry) and `leo-copywriter` (personal copy builder/reviewer split for the site and
work notes; housed here for now, intended to move to its own repository later).

### Sidecar reviewers

- `leo-pm-reviewer` — sidecar PRD quality review. Shares no skills with PM.
- `leo-design-reviewer` — design critique. Shares design skills with the designer.
- `leo-design-prototype-reviewer` — prototype critique against the builder's mechanics ledger; when a prototype exists it owns the whole usability score (visual through the real states plus behavioural heuristics), the design reviewer keeping completeness, traceability and drift.
- `leo-eng-reviewer` — convention audit. Shares eng skills with `leo-eng`.

Reviewers are the independence case of the two transports: spawned or run in a fresh
session, never impersonated by the session that produced the work they judge. They never
write code or merge. Output is audit reports + fix recommendations, consumed by the doer.
Report the verdict to the dispatching lead when review is complete.

### Diagram sources

- `docs/raw_sources/dependency-map/dependency-map.html` — plugin dependency map, generated from `dependency-map.architecture.json` with Archify (`finalize architecture <spec> <html> --quality showcase`). Edit the JSON and re-run; do not hand-edit the HTML.
- `docs/raw_sources/ORGANOGRAM_TARGET_STATE.md` — tier model + dependency mismatches (M1–M7).
- `docs/raw_sources/ORGANOGRAM_CHART.html` — standalone render of the organigram.


### Dependency layers
The module graph is a star: every plugin depends on `leo-registry` and on nothing else, except `leo-guardians` and `leo-adapters`, which depend on nothing, and the registry depends on nothing (tested). Plugins also use knowledge aliases that the registry resolves into `leo-shared`; that use is optional, goes through the registry and is not a declared dependency, so `leo-shared` is a shared base, not a second root. Dependency is separate from control. Who directs whom is unchanged: `leo-ctpo` delegates to the role modules `leo-dev-ex`, `leo-platform`, `leo-qa`, `leo-security`, `leo-product` and `leo-prod-ops` — impersonating their agents by default — and reaches the `leo-librarian` library through its skill aliases, while `leo-admin` holds the commands and preferences the person uses. The constitution and soft-skills content now lives in `leo-shared`, reached through registry aliases.
