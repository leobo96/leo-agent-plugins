#!/usr/bin/env python3
"""Build <wiki dir>/index.html from the viewer template with every .md page embedded, so it opens over file://."""
import argparse
import base64
import json
import pathlib
import sys

SLOT = '<script type="application/json" id="wiki-pages">{}</script>'
FONT_SLOT = "/* wiki-fonts */"
LABELS_PREFIX = "const LABELS = "
# Viewer chrome per language. Keys must match the template's LABELS object; add a language by adding a block.
LANGUAGES = {
    "en": {"aliases": ("en", "english", "inglese"), "labels": {
        "contents": "Contents", "navLabel": "Wiki contents", "pagerLabel": "Previous and next page",
        "loading": "Loading…", "loadingDiagram": "Loading diagram…", "copy": "Copy", "copied": "Copied",
        "selectToCopy": "Select to copy", "darkTheme": "Dark theme", "lightTheme": "Light theme",
        "previous": "Previous", "next": "Next", "couldNotLoad": "Could not load",
        "rebuildHint": "Rebuild the viewer with scripts/leo-build-wiki-viewer.py."}},
    "it": {"aliases": ("it", "italian", "italiano"), "labels": {
        "contents": "Indice", "navLabel": "Indice del wiki", "pagerLabel": "Pagina precedente e successiva",
        "loading": "Caricamento…", "loadingDiagram": "Caricamento del diagramma…", "copy": "Copia", "copied": "Copiato",
        "selectToCopy": "Seleziona per copiare", "darkTheme": "Tema scuro", "lightTheme": "Tema chiaro",
        "previous": "Precedente", "next": "Successiva", "couldNotLoad": "Impossibile caricare",
        "rebuildHint": "Ricostruisci il visualizzatore con scripts/leo-build-wiki-viewer.py."}},
}


def language_code(name: str) -> str:
    wanted = name.strip().lower()
    for code, spec in LANGUAGES.items():
        if wanted in spec["aliases"]:
            return code
    print(f"warning: no viewer labels for language {name!r}; using English", file=sys.stderr)
    return "en"
FONTS = (("normal", "source-serif-4-latin-opsz-normal.woff2"), ("italic", "source-serif-4-latin-opsz-italic.woff2"))


def font_faces(fonts_dir: pathlib.Path) -> str:
    """Inline Source Serif 4 (OFL-1.1, assets/fonts/OFL.txt) so the reading face works offline."""
    rules = []
    for style, name in FONTS:
        data = base64.b64encode((fonts_dir / name).read_bytes()).decode()
        rules.append(
            '@font-face { font-family: "Source Serif 4"; font-style: %s; font-weight: 200 900; font-display: swap; '
            'src: url(data:font/woff2;base64,%s) format("woff2"); }' % (style, data)
        )
    return "\n  ".join(rules)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("wiki_dir", type=pathlib.Path)
    parser.add_argument("--index-file", default="README.md", help="index file path relative to wiki_dir")
    parser.add_argument("--language", default="English", help="the repo's Wiki language key (name or code); sets the viewer labels and lang tag")
    parser.add_argument("--template", type=pathlib.Path, default=pathlib.Path(__file__).resolve().parent.parent / "assets" / "wiki-spa.html")
    args = parser.parse_args()

    wiki_dir = args.wiki_dir.resolve()
    if not (wiki_dir / args.index_file).is_file():
        print(f"error: index file {args.index_file} not found in {wiki_dir}", file=sys.stderr)
        return 1
    template = args.template.read_text()
    if template.count(SLOT) != 1 or template.count(FONT_SLOT) != 1:
        print(f"error: template {args.template} lacks the wiki-pages or wiki-fonts slot", file=sys.stderr)
        return 1

    pages = {path.relative_to(wiki_dir).as_posix(): path.read_text() for path in sorted(wiki_dir.rglob("*.md"))}
    payload = json.dumps(pages, ensure_ascii=False).replace("</", "<\\/")
    code = language_code(args.language)
    lines = template.split("\n")
    labels_at = [i for i, line in enumerate(lines) if line.startswith(LABELS_PREFIX)]
    if len(labels_at) != 1:
        print(f"error: template {args.template} lacks the LABELS line", file=sys.stderr)
        return 1
    lines[labels_at[0]] = LABELS_PREFIX + json.dumps(LANGUAGES[code]["labels"], ensure_ascii=False) + ";"
    template = "\n".join(lines).replace('<html lang="en">', f'<html lang="{code}">', 1)
    template = template.replace(FONT_SLOT, font_faces(args.template.resolve().parent / "fonts"))
    html = template.replace(SLOT, SLOT.replace("{}", payload)).replace('const INDEX_FILE = "README.md";', f"const INDEX_FILE = {json.dumps(args.index_file)};")
    (wiki_dir / "index.html").write_text(html)
    print(f"wrote {wiki_dir / 'index.html'} with {len(pages)} page(s), labels in {code}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
