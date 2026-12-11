# Classifier brief (reclassify into core / extra / other; read-only)

Use this brief when only the class must be re-judged, for example after outside changes or a rebase. For a fresh corpus, use the read pass brief listed in the `corpus-mode` reference (read pass, step 2), which classifies in the same read. Agent: `general-purpose` on the standard model. Fill every `{{...}}`, and grep for a leftover `{{` or `LIST` before dispatch. A `<...>` is a format description and stays.

---

You classify Playwright tests **by reading them**. No scripts, no edits, no Playwright.

- **Worktree (read-only):** `{{worktree}}`.
- **Your files:** `{{chunk file}}`.
- **How to read:** read every spec in full, in chunks of about 400 lines; never only the start and end. Open the helpers when a claim depends on them.

**Classes:** read `{{skill dir}}/references/corpus/rubric-and-classes.md` first and apply its class definitions exactly (one core test per goal across the whole repo; do not propose a core test for a spec whose goal already has one in `{{spec root}}/ui/<journey>/core/`).

**Output:**
- For each `test()`, append one JSON line to `{{output file}}`:
  `{"s":"<path under e2e root without .spec.ts>","t":"<exact title incl. describe path joined by ' > '>","now":"core|extra|cosmetic|analytics","cls":"<class>","why":"<one short clause; empty when cls equals now>"}`
- Loops: one row per generated title when the items are literal, else the template.
- Your row count per spec equals its `test()` count.

**Final reply:**
- Counts per class, and how many differ from `now`.
- Goals whose spec has no core test.
- Whether you opened the helpers.
- Any spec you could not read in full.
