# Diagrams and charts first

A slide that explains a structure, a flow, a comparison or a number is a diagram or a chart. Bullets are the fallback, not the default. A deck with no diagram or chart is not finished.

## Find the source first
Before drawing, look for the repo's own diagrams and reuse their structure: `docs/**/*chart*`, `*flowchart*`, `*organogram*`, dependency maps, `ARCHITECTURE.md`. Draw what the source shows, with the source's tiers, edges and labels. Name the source in the slide footer. Never invent a hierarchy the source does not have.

## Pick the form by the question
| Slide says | Draw |
|---|---|
| Who reports to whom | Org chart: parent over children, bus lines, group bands |
| What happens in order | Flow: cards in a row joined by connectors, one owner per step |
| Who may do what | Matrix: roles as rows, capabilities as columns, a filled dot for yes and an empty ring for no |
| What loads when | Layers: a stack or staircase, one bar per level |
| How much, how many | Bar chart, with values in the labels |
| Two things compared | Two columns with the same rows, never two paragraphs |

## Rules
- Mechanics are in the Slides type's own `diagrams.md` and `diagram-recipes.md` (read them from the created artifact): boxes first, connectors second, boxes on a grid, connectors from edge midpoint to edge midpoint, labels in `<p>` elements beside the line, never inside an SVG.
- All colours, radii and strokes come from the design system. One accent for the thing the slide is about; everything else neutral. Pillar or category colours only for what they name.
- Text in diagrams is at least 24 px, and each box is wider than its longest word.
- The title states what the diagram shows ("Un orchestratore dirige gli specialisti"), and the footer names the source.
- A diagram is not decoration: if it carries no fact, replace it with the fact.

## Check
- Count the slides: at least one in three carries a diagram, chart or illustration.
- Preview every diagram. A connector that crosses a box, or a label touching a line, is a defect.
