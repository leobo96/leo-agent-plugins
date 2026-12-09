# Page style

The viewer template is designed for long-form reading: a serif body at a 38rem measure, a standfirst under the title, hairline rules instead of boxes, and one restrained accent. Copy that fights the template reintroduces the generic AI look. Follow these rules on every page you write.

## Opening
- The first paragraph under the `# Title` is the standfirst: one or two full sentences saying what the page covers and why a reader cares. No label (`**TL;DR:**`, `Summary:`), capital first letter, ends with a full stop.
- Titles are plain nouns in sentence case, without a type suffix such as "(plugin)" or "Overview of".

## Prose
- Write paragraphs. A list is for parallel items a reader scans; never a `- **Label:** sentence` list, which is a table or paragraphs in disguise.
- Code formatting only for things a reader types or opens: paths, commands, flags, config keys, literals. Role, skill, plugin and product names are plain text.
- Sentence case for every heading. No em dashes; use a comma, colon, parentheses or a new sentence.
- Bold at most once per section, for the one term a reader must not miss.

## Tables and diagrams
- A table earns its place when rows share three or more attributes. Do not repeat a value down the first column; group rows under a sub-heading or put the shared value in the intro sentence.
- Keep cell text short enough to avoid mid-word wraps; long paths go in the prose under the table.
- A Mermaid diagram shows one flow or structure, at most about 10 nodes, top-down (`flowchart TD`) unless the flow is a short chain. Split a larger one. Never use a Mermaid `timeline`: it renders as one wide row that overflows the measure; a two-column date table reads better.

## The index file
- The index is a start page, not a second sidebar: what the repo or product is in two or three sentences, then the first three pages to read and why, then the full reading order the sidebar is built from.

## Language
- Write every page in the `Wiki language`, headings and diagram labels included; paths, commands and skill names stay as they are. Follow that language's copy conventions (for Italian, a curly apostrophe in prose).
- Pass the same language to the build script so the viewer's own labels match.
- A translation is a mirrored copy under `<Wiki directory>/<code>/` (see `references/wiki-spa.md`); the viewer then offers a language toggle. Translate a page only when asked, and keep both copies in step: a change to one is proposed for the other.

## Changing the template
The rules come from the unslop writing rules in the `leo-product` module (design-ui-copy-rules) and the unslop design rules and craft floor in the `leo-product` module (design-reviewer-critique-review). A change to `assets/wiki-spa.html` passes a design review in that skill before it lands: no P0 and an AI slop grade of B or better. Keep the reading face (Source Serif 4, OFL-1.1, embedded by the build script), the 38rem measure, the 2rem link targets (2.75rem on touch and narrow screens), and the lazy Mermaid load.
