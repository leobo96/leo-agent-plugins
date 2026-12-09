# How the plugins communicate

The plugins form a star. Workers know nothing about each other. A manager (`leo-router`, or a repo's own orchestrator) knows all of them, hands each one its work in a brief, and collects the reports. This page explains the rules and walks through examples.

## 1. The shape

```mermaid
flowchart TD
    U([User]) --> CTPO[leo-router<br/>tech lead / manager]
    CTPO -->|brief| HOP[leo-head-of-product<br/>product hub]
    CTPO -->|brief| QA[leo-qa]
    CTPO -->|brief| SEC[leo-security]
    CTPO -->|brief| PLAT[leo-platform]
    CTPO -->|brief| PROD[leo-prod-ops]
    CTPO -->|brief| DEX[leo-dev-ex]
    CTPO -->|brief| LIB[leo-librarian]
    HOP --> PM[PM]
    HOP --> DES[designer]
    HOP --> DR[design reviewer]
    HOP --> ENG[coder]
    HOP --> ER[code reviewer]
    CONST[(leo-constitution<br/>shared rules, vocabulary)]
    QA & SEC & PLAT & PROD & DEX & LIB & HOP -.reads.-> CONST
```

- Solid arrows are work going down and a report coming back up.
- Dotted arrows are the only dependency a worker has: the constitution (shared rules and the repo vocabulary) and `leo-soft-skills`.
- Workers never point at each other. A test (`tests/cases/33-composition-root-modules.sh`) fails if a worker's dependencies skill names another worker.

## 2. Who knows what

| Plugin | Knows |
|---|---|
| `leo-constitution` | nothing |
| `leo-soft-skills` | the constitution |
| `leo-product`, `leo-platform`, `leo-qa`, `leo-security`, `leo-dev-ex`, `leo-prod-ops`, `leo-librarian` | the constitution and soft-skills only |
| `leo-router` | every worker (its `<plugin>-dependencies` skill maps each alias) |
| `leo-composition-root` | the full list of modules and what each provides |

Inside `leo-product`, the PM, designer, design reviewer, coder and code reviewer name only the head of product. They refer to one another by role words ("the coder", "the code reviewer").

## 3. Role words and the brief

A worker that needs another role's rule says it in plain words. The manager writes the exact skill into the brief.

```mermaid
sequenceDiagram
    participant M as Manager (leo-router)
    participant P as leo-platform
    participant Q as leo-qa
    M->>M: look up "quality gate" in registry.md
    M->>P: Brief: ship PR 42. The quality gate is leo-qa-sign-off.
    P->>P: its ship skill says "check the quality gate verdict"
    P->>P: reads the brief, finds leo-qa-sign-off
    P-->>M: report: PR carries PASS, merged
```

The lookup table is `plugins/leo-composition-root/skills/leo-composition-root/references/registry.md`.

If the brief does not name the skill, the worker does not guess. It skips that step and says so in its report. The rule lives in `leo-constitution-agent-behavior-rules/references/subagents.md`.

## 4. Example: a feature end to end

```mermaid
sequenceDiagram
    participant U as User
    participant M as leo-router
    participant H as leo-head-of-product
    participant Q as leo-qa
    participant S as leo-security
    participant P as leo-platform
    U->>M: add an invite flow
    M->>H: brief: act as the coder; conventions skill; goal, files, acceptance
    H->>H: impersonates the coder, implements
    H-->>M: files changed, checks, open risks
    M->>H: brief: act as the code reviewer
    H-->>M: findings, none blocking
    M->>Q: brief: QA sign-off for this diff
    Q-->>M: PASS
    M->>S: brief: security sign-off (it touches auth)
    S-->>M: PASS
    M->>P: brief: ship. Quality gate is leo-qa-sign-off, security gate is leo-security-sign-off
    P-->>M: merged, promotion PR opened
    M-->>U: outcome first, then what changed
```

Why the head of product impersonates instead of spawning: a subagent cannot spawn another subagent. The hub carries the role itself, so it stays one dispatch deep.

## 5. Example: product roles never talk directly

```mermaid
flowchart LR
    DES[designer] -- report --> HOP[head of product]
    HOP -- design doc in the brief --> ENG[coder]
    ENG -- report --> HOP
    HOP -- diff in the brief --> ER[code reviewer]
    ER -- findings --> HOP
```

The designer never hands a spec to the coder. It reports to the head of product, who passes the spec on in the next brief.

## 6. Example: a missing dependency

The user installs only `leo-platform` and `leo-constitution`. Platform's ship skill says "check the quality gate verdict". No manager briefed it, so it does not know a QA skill. It says: "the brief did not name the quality gate, so I did not check for a verdict", skips that step, and reports.

Every worker's own `<plugin>-dependencies` skill states what happens when something it relies on is absent: optional means skip and continue, required means stop and ask.

## 7. Adding a new worker

1. Create the plugin. Its dependencies skill lists at most `leo-constitution` and `leo-soft-skills`.
2. In its skills, name other roles by plain words only.
3. In `leo-router`, add the worker to its `leo-router-dependencies` table and add each new role word to `registry.md`.
4. Add the worker to `leo-composition-root`.
5. Run `bash tests/run.sh`. The layering test fails if the worker names another worker.
