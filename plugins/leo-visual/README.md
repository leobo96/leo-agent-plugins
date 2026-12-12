# leo-visual

Leo's visual design library: the foundations every surface shares, extracted
from the product plugin so web design and slide design can build on them without
living inside the product team. UI design (states, flows, density, the app
design system) stays with the product team.

## Skills

- `leo-visual-foundations-rules` — hierarchy, spacing, layout method,
  surfaces, icons and illustrations.
- `leo-visual-color-rules` — OKLCH, tonal scales, APCA/WCAG contrast, dark
  mode, gamut.
- `leo-visual-typography-rules` — typefaces, type scale, leading and
  tracking, line length, wrapping.

- `leo-visual-web-design-rules` — web surfaces a visitor reads or acts on
  (landing, pricing, docs, blog, portfolio): surface modes, macrostructure,
  material inventory, tiered gates, anti-defaults. Absorbed the former
  `marketing-pages.md` seed from foundations.
- `leo-visual-slide-design-rules` — decks and presentations on a fixed
  canvas: sequence, action titles, diagram-first evidence, distance
  legibility, pacing, speaker notes, facts-only lint. Absorbed the slide
  design references formerly vendored in the comms slides skill.

- `leo-visual-reviewer-critique-review` — the shared visual critique base
  for every surface: modes (Persuade, Read, Experience, Operate) declared
  before scoring, cold passes, concept veto, detector taxonomy with
  reasoned ignores, seven-dimension critique, floor-gated visual score V.
  Product review potentiates it with an Operate lens; the base alone never
  issues a full product verdict on app UI.

- `leo-visual-init-design-context` — initialise or update a project's
  DESIGN.md visual identity layer: tokens verbatim from code, canonical
  body, named rules, computed contrast, dormant tokens declared; output
  reviewed independently, never self-validated.

Consumers reach these through the registry knowledge aliases
`visual-foundations`, `visual-color`, `visual-typography`, `web-design`,
`slide-design`, `visual-review` and `design-context`. No agent is created without its
reviewer counterpart, and web or slide output is never self-scored.
