# Exploratory probes (charter, one probe at a time)

Distilled from gstack (MIT) `qa/sections/exploratory.md`; a rewrite, not a copy.

1. **Charter per behavior:** contract, risk, entrypoint, isolation, exit condition, source, commands and inputs. Save charters in the report.
2. **Budget:** a smoke pass on a diff stops after about 5 minutes or 12 probes; a quick browser pass about 3 minutes, a full one about 15. Stop when scoped contracts are tested or blocked: each documented input rule needs a probe that breaks only that rule while satisfying every other. Rules uncovered at the cap go in a limits list.
3. **Probe loop:** each probe is one native command or interaction plus its checks. Never batch probes.
   - First demonstrate success: the output and the durable effects.
   - Before each next probe write down the observation, the hypothesis and the exact next command.
   - Capture the exit code, stdout and stderr of each probe as evidence; a capture containing credentials is not evidence you may quote.
   - No detached probes; expiry of the budget stops probing and the report lists unfinished coverage.
4. **Replay before repair:** replay the exact failing command or request from the same initial fixture state, then minimize it. A different input or a regression test is not a replay.
5. **Revalidate** after any source, command or fixture change: anything touched is unproven until probed again.
6. **Handoff:** in a QA run the parent owns severity, root cause and the regression gate before a verified repair; in a review, return findings before fixes and ask before adding a proposed test; planning only proposes charters.
