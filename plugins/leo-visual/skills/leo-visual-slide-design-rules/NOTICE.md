Baseline references moved here from the comms slides skill in phase 3 of
the leo-visual extraction; their vendoring terms travel with them. Each
vendored file carries its own banner; the text is copied, with the
omissions the banner states.

- `references/clarity-presentation-design.md`: `presentation-design` by
  jwynia (https://github.com/jwynia/agent-skills). Its SKILL.md frontmatter
  declares `license: MIT`; the repository has no LICENSE file, so no
  licence text is shipped for it.
- `references/storytelling-agent-slides.md` and
  `references/common-mistakes-agent-slides.md`: `slides-critique` by the
  agent-slides contributors (https://github.com/mpuig/agent-slides). MIT,
  full text in `LICENSE-agent-slides`.
- `references/layout-presentation-design.md`: `presentation-design` by
  Aaron Vanston (https://github.com/aaronvanston/skills-presentations).
  MIT, full text in `LICENSE-skills-presentations`. Its colour tables are
  left out so the design system stays the only palette source.

`references/diagrams-and-charts.md` and `references/illustrations.md` are
this repo's own material, moved with the baseline.

Mechanisms extracted and rewritten in this repo's own words, audited
2026-12-12. No source text is copied.

- huashu-design (alchaincyf, https://github.com/alchaincyf/huashu-design,
  MIT since 2026-05-14; the author declares derivation from Anthropic
  Claude Design prompts, so principles are extracted, never text):
  directions as real artefacts instead of textual style menus,
  borrow-one-layer from a measured reference, brand assets before colour
  values, facts-only lint with no aesthetic score, look ledger across
  decks. Not taken: the 92-style library and specimens, social/motion/TTS
  modules, scripts, taste memory stored outside the system, the
  multi-surface monolith shape itself.
- Anthropic canvas-design is deliberately not a source: it designs
  posters, and its minimal-text doctrine is toxic for informative decks.
  The informative-slide rules in `references/directions-and-lint.md` are
  written in-house where the audited packages had a gap.
