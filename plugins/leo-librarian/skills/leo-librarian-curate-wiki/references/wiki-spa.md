# Wiki viewer (single-page app)

The template is `assets/wiki-spa.html`. `scripts/leo-build-wiki-viewer.py` copies it to `<Wiki directory>/index.html` with every `.md` page under the wiki embedded as JSON, so the file opens straight from disk (`file://`). The viewer renders Markdown and Mermaid and builds the sidebar from the index file's headings and links. Libraries load from jsDelivr at pinned versions, so the first open needs a network connection.

## Build it (after every approved write)

```bash
python3 "<skill dir>/scripts/leo-build-wiki-viewer.py" "<Wiki directory>" [--index-file <path relative to the wiki directory>]
```

`--index-file` defaults to `README.md`. The output is generated: do not hand-edit `index.html`; change the template instead. A page missing from the embedded set (added after the last build) is fetched over HTTP when the folder is served, and shows a rebuild hint on `file://`.

## Open it

Open `<Wiki directory>/index.html` in a browser.

## How links resolve

A relative `.md` link in any page becomes a `#/<path>` route, resolved from the page's own folder, so pages link to each other with plain relative Markdown links. The sidebar lists every `## Heading` and page link in the index file, in order.
