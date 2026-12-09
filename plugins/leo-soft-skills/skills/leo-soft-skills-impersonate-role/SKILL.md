---
name: leo-soft-skills-impersonate-role
description: Use when a lead agent must carry a role's work itself instead of spawning it, when a brief says to act as a named role, or when choosing between impersonating a role and spawning it as a subagent.
---

# Impersonate a role

A lead can do a role's work in its own session (**impersonate**) or hand it to a subagent (**spawn**). This skill is the one method for the first. It names no role: which agent or skill implements a role comes from the composition root.

## Impersonate or spawn
- **Impersonate** when the step is small, needs the lead's context, or the lead is itself a subagent (a subagent cannot spawn another subagent, so a delegated lead impersonates).
- **Spawn** when the step is large, parallel with other work, or its output would bury the lead's context. Name the model on every dispatch.
- The agent budget answer still applies before any spawn.

## How to impersonate
1. **Resolve the role** to its agent definition through the composition root; a role with no row is not installed, so say so.
2. **Load every skill** in that agent definition's `skills:` list before acting; the role works only with those.
3. **Adopt its scope and restrictions** from the definition, including what it must never do (write code, design, review its own work).
4. **One role at a time.** Do not blend two roles' decisions in one turn; finish, hand back, then switch.
5. **Say which role you are acting as** in the first line of the work, and when the turn ends hand the result to the reviewer or sign-off that role's definition names.

## Limits
Impersonation changes the lens, not the permissions: the lead's tools and the user's rules stay in force, and a role's reviewer is never the same session that produced the work.
