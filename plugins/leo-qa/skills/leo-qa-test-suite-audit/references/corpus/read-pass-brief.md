# Read-pass brief (score, class and verdict; read-only)

Copy this brief and fill every `{{...}}`. Before dispatch, grep the filled text for a leftover `{{` or `LIST`. A `<...>` is a format description and stays. Agent: `general-purpose` on the standard model, one per chunk.

Mode A (step 2) asks for everything. Mode B (step 4 rescore) asks only for `c`, `sc` and `left`: drop the `cls` and `verdict` fields.

---

You score and classify Playwright tests **by reading them**. Never write or run a script, regex counter or parser to score; a scripted pass is rejected.

- **Worktree:** `{{worktree}}` (read-only). No edits, no CI, no Playwright, no git writes.
- **Your files:** `{{chunk file}}` (one spec path per line, under `{{e2e root}}`). Score every test in these files, and only these files.
- **If a listed path is missing:** locate the spec by its file stem with Glob under `{{e2e root}}` (it may have moved or been split). If nothing matches, skip it and say so.
- **How to read:**
  - Read each spec in full with the Read tool, in chunks of about 400 lines. Never judge a test from its title, or from the start and end of a file.
  - Open every helper, page object and fixture a test's outcome depends on (`{{shared helpers dir}}`, `{{fixtures dir}}`).
  - A test inside a `describe` with `test.use`/`beforeEach` counts the shared setup.

**Rubric, calibration and classes:** read `{{skill dir}}/references/corpus/rubric-and-classes.md` first and apply it exactly (C1-C5 scored 0-2, the timeout and positional-pick calibration, the class definitions). Named timeouts come from `{{timeouts module}}`.

**C2 verdict (Mode A):**
- `KEEP`: one claim. Quote it.
- `SPLIT`: list each part as `{title, asserts, cls}`, with titles in the user's verb.
- `TRIM`: name the incidental assertion to drop, and which other test already asserts it.
- `MOVE`: the whole claim belongs to another class.
- Also give `setupCost` (how many times a long walk would be repeated) and `scoreAfter`.

**Output:**
- After each spec, append one JSON line per `test()` to `{{output file}}`:
  `{"s":"<path under e2e root without .spec.ts>","t":"<exact title, describe path joined by ' > '>","c":[C1,C2,C3,C4,C5],"sc":<sum>,"left":"<what keeps it below 10, empty if 10, under 140 chars; start with 'C2:' when C2 < 2>","cls":"<class>","verdict":{...}}`
- **Loops:**
  - Literal items: one row per generated title.
  - Otherwise: one row with the loop's title template, written exactly as in the code (for example `${name} opens`).
- Your row count per spec must equal its `test()` count. Count every `test(` and every loop once.

**Final reply (one paragraph):**
- Tests scored, how many are at 10, and rows per spec versus `test()` count.
- Whether you opened the helpers for every spec, and that you read `rubric-and-classes.md`.
- Any spec you could not read in full.
