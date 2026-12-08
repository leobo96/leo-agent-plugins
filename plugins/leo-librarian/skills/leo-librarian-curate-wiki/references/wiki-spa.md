# Wiki viewer (single-page app)

The template is `assets/wiki-spa.html`: one static file that reads the index file and the pages over HTTP, renders Markdown and Mermaid, and builds the sidebar from the index file's headings and links. Libraries load from jsDelivr at pinned versions; nothing is built.

## Create it (only when missing)

```bash
WIKI="<Wiki directory>"
test -e "$WIKI/index.html" || cp "<skill dir>/assets/wiki-spa.html" "$WIKI/index.html"
```

If the `Wiki index file` is not `<Wiki directory>/README.md`, set `INDEX_FILE` in the copied `index.html` to its path relative to the `Wiki directory`. Never overwrite an existing `index.html`: the repo may have customized it.

## Open it

`fetch` is blocked on `file://`, so serve the folder:

```bash
python3 -m http.server 8000 --directory "<Wiki directory>"
# then open http://localhost:8000/
```

## How links resolve

A relative `.md` link in any page becomes a `#/<path>` route, resolved from the page's own folder, so pages link to each other with plain relative Markdown links. The sidebar lists every `## Heading` and page link in the index file, in order.
