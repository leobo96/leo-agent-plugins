---
name: leo-shared-impersonate-role
description: Use when a lead must carry a role's work, when choosing between impersonating a role and spawning it as a subagent, or when switching roles inside one session.
---

# Impersonate a role

A role is reached through its capability alias: the alias names the intent, the
registry resolves it to the role's agent, and the agent file is the interface —
scope, lanes, prohibitions, report format. The same interface has two
transports. **Impersonate** is the default: the lead does the role's work in its
own session. **Spawn** hands it to a subagent and is the motivated exception.
This skill is the one home of that choice and of the impersonation method; it
names no role.

## Impersonate by default

Impersonate unless a spawn motivation below applies. A lead that is itself a
subagent impersonates, since it cannot spawn. Smallness is not the test: the
default holds for large steps too, when none of the four motivations does.

## Spawn only with a stated motivation

Spawn only when one of these holds, and state which in the brief:

- **Independence.** A reviewer, sign-off or gate must not be the session that
  produced or repaired the work. Never impersonate the judge of your own output.
- **Real parallelism.** The step runs alongside other work on disjoint files.
- **Context protection.** The step's output would bury the lead's context.
- **Tool restriction.** The harness must enforce the agent file's `tools:` list
  (for example a read-only reviewer). Impersonation does not inherit it.

The agent budget answer still comes before the first spawn, and the model is
named on every dispatch; both rules live with the routing rules, not here.

## How to impersonate

1. **Resolve the intent** through the registry to the role's agent definition.
   A role with no row is not installed; say so instead of improvising it.
2. **Declare the role** in the first line of the work: which role, which intent.
3. **Lane-load.** Load only the skill of the lane the agent file routes the
   intent to, plus the always-on skills its lane-load line names. The `skills:`
   preload is for a spawned session; loading it all in-process pays the spawn
   cost without the isolation.
4. **Adopt the contract**: the role's scope, its Never list, its report format
   and its handoff. Work that falls outside the scope goes back to the lead,
   not into a neighbouring role's lane.
5. **Close with the role's report**, outcome first, then hand the result to
   whoever the agent file names — reviewer, sign-off or the lead.

## Switching roles in one session

One role at a time. Loaded lane skills stay in context after a switch; the
hygiene is in what you declare, not in pretending they are gone.

- **Close the role** before opening another: its report in its format, the
  decisions taken as that role, and what stays open.
- **Open the next role** with its declaration line, and treat the previous
  role's decisions as cited inputs — named, quoted where they bind — never as
  silent constraints the new role merely inherits.
- **No blending.** Do not merge two roles' decisions into one undifferentiated
  turn; if a decision belongs to the other role, close, switch, decide there.
- **Judging is independence.** If the next role must review, sign off or gate
  work an earlier role produced in this same session, that is the independence
  motivation: spawn it or use a fresh session. Switching hats does not create
  a second pair of eyes.

## Limits

Impersonation changes the lens, not the permissions: the lead's tools and the
user's rules stay in force, and a role's tool restriction binds only when
spawned. A gate or reviewer is never impersonated by the session that produced
the work it judges.
