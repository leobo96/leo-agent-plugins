# Wiki viewer (single-page app)

The template is `assets/wiki-spa.html`. `scripts/leo-build-wiki-viewer.py` copies it to `<Wiki directory>/index.html` with every `.md` page under the wiki embedded as JSON, so the file opens straight from disk (`file://`). The viewer renders Markdown and Mermaid and builds the sidebar from the index file's headings and links. The reading face, Source Serif 4 (OFL-1.1, licence in `assets/fonts/OFL.txt`), is embedded as base64 `@font-face` rules into the template's `/* wiki-fonts */` slot, so type renders offline. marked and DOMPurify load from jsDelivr at pinned versions, so the first open needs a network connection; Mermaid loads only on a page that has a diagram, and a diagram that cannot render falls back to its source.

## Build it (after every approved write)

```bash
python3 "<skill dir>/scripts/leo-build-wiki-viewer.py" "<Wiki directory>" --language "<Wiki language>" [--index-file <path relative to the wiki directory>]
```

`--language` takes the `Wiki language` key, as a name or a code (`Italian`, `it`); it fills the template's `LABELS` object and sets `<html lang>`. English and Italian are built in (a code with a `LANGUAGES` block); another language falls back to English with a warning until a block is added to `LANGUAGES` in the script, with the same keys as the template's `LABELS`. `--index-file` defaults to `README.md`. The output is generated: do not hand-edit `index.html`; change the template instead. A page missing from the embedded set (added after the last build) is fetched over HTTP when the folder is served, and shows a rebuild hint on `file://`.

## Open it

Open `<Wiki directory>/index.html` in a browser.

## How links resolve

A relative `.md` link in any page becomes a `#/<path>` route, resolved from the page's own folder, so pages link to each other with plain relative Markdown links. The sidebar lists every `## Heading` and the page links in list items under it, in order; links in paragraphs (such as a start-here paragraph) stay out of the sidebar, and a heading with no list links is skipped. On the start page itself those grouped lists are not repeated in the body, since the sidebar shows them; the previous and next links continue the reading order. Diagrams take their colours from the template's tokens, a diagram up to 30% wider than the column shrinks to fit, and a table column of numbers is right-aligned with tabular figures.

## Design

The template is an editorial reading layout: warm paper and ink tokens in OKLCH with a dark remap, one green accent, a 38rem measure, a standfirst style for the first paragraph, booktabs-style tables and hairline-ruled diagrams. Copy rules that keep pages consistent with it are in `page-style.md`; template changes pass the design review named there.

## Translations and the language toggle

The default language (the `Wiki language` key, passed as `--language`) lives at the wiki root. A translated copy lives in `<Wiki directory>/<code>/`, with the same folder tree and the same index file (for example `docs/wiki/en/README.md`, `docs/wiki/en/concepts/org-model.md`). The build script looks for a `<code>/<index file>` for every language it has labels for and embeds them all.

When at least one translation exists, the sidebar shows a button with the name of the next language. It opens the same page in that language (or that language's index when the page has no counterpart), swaps the sidebar, buttons and screen-reader labels, sets `<html lang>`, and remembers the choice in `localStorage`. A first visit with no saved choice uses the browser's language when the wiki has it. With no translation folder there is no button. Links between pages stay relative, so a translated page links to its translated neighbours.
