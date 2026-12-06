# Canvas design principles

Skills in this plugin **produce design artifacts before implementation**: canvas mockups, component layouts, interaction flows, token decisions and design-system sketches. The output is a specification (markdown, tables, mockup markup, token JSON) that an implementation skill in `leo-coding-plugin` consumes.

**Read-only boundary.** These skills never edit application code. They may write canvas/design documents and references, but they never write a `.tsx`, `.ts`, `.vue`, `.svelte`, `.css`, `story` or any source file the compiler consumes.

**No consumption.** A design skill reads the user's brief, existing canvas documents and the repo's design tokens. It does not read built output, compiled bundles or deployed screens.

## Design vocabulary (consumed by leo-coding-plugin)

| Concept | Meaning | Where it lands |
|---|---|---|
| `Canvas spec` | A component layout: slots, responsive breakpoints, variant grid | `leo-coding-plugin:leo-react-components` |
| `Token decision` | A color, spacing, radius, shadow or type scale value | `leo-coding-plugin:leo-typescript-core` (`money fields`, `constants`) |
| `Interaction flow` | A user journey with states, transitions and edge cases | `leo-coding-plugin:leo-routing` |
| `Design token` | A named value with a provenance (semantics vs. raw) | `leo-coding-plugin:leo-zod-schemas` |
