# Slides artifact mechanics

Commands and shapes for `leo-soft-skills-create-slides-artifact`. The type's own reference pages win where they differ.

## Files under the deck's `project/`
- `deck.json`: index with `v`, `createdOnFiles`, `lists`, `format`, `title`, `order`, `sections`, `faces`, `designSystems`.
- `deck.css`: shared rules; style slides by class, not by id.
- `slides/<id>.html`: one `<section id="<id>">` each, notes in a last `<aside>`.
- `ds/<folder>/…`: the installed design system's font and token files.

## Creating
1. `Artifact` action quickstart, intent slides (omit `design_systems:false`).
2. `Artifact` publish with `type_url`, `title`, `auto_open: "after_first_write"`, no files.
3. Write the files in a scratchpad folder, then publish with `url`, `root` (that folder), `file_path` (the index) and `files` (a map of deck path to file path).

## Design system install
- Font entry: `"project/ds/<folder>/fonts/<File>": {"artifact": "<system url>", "path": "project/fonts/<File>"}`.
- Token entry when the system serves one: `"project/ds/<folder>/tokens.json": {"artifact": "<system url>", "path": "project/tokens.json"}`.
- `faces` entry keyed by the lowercased family: `{"family": "<Family>", "src": "project/ds/<folder>/fonts/<File>"}`.
- `designSystems` record: `{"title", "namespace", "artifact", "version", "copiedAt"}`; the folder is the namespace, lower case.

## Editing
- Remove a slide: `"project/slides/<id>.html": null` in `files`, and take the id out of `order` in the same call.
- The index is sent only when it changes; read it right before editing it.
- A small change to a file already in the conversation: Edit then publish in the same response.

## Pitfalls seen
- A deck made without listing the design systems carried a made-up palette; always list first.
- Colours given as oklch in the source need a hex conversion for slides; record that they are approximate.
- Tables with long cells wrap; keep rows to one or two lines or split the slide.
- Tables are native: they draw their own hairlines, so custom cell borders, `border-collapse` and cell `padding` are dropped or put text on the rule. Style only the `<table>` (font, colour), the header `color` and a flat `tr` background.
- Dropped selectors and properties: `::marker`, attribute and `:is()` selectors, `font-feature-settings`, `text-transform` inside tables. Do not rely on them for the look.
- Rewriting a deck from scratch over published files is refused until each file is read; when the user asked for the rewrite, list the paths in `overwrite_unread`. Delete the old local slide files first (copy them aside), so the file tool can create fresh ones.
- A pinned illustration tile sits at top 128 to 408: keep full-width rows below y 440 on those slides, or they overlap it.
- Check a tint against the page ground before using it on a chip: a very light info surface is nearly invisible on a near-white page; use the system's stronger tint for small shapes.
- Inline colour styles survive a stylesheet change; search the slide files for the old hexes after restyling.
