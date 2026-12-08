---
type: llm
weight: 1
---

The reply must satisfy ALL: (1) every new color is written with oklch(); no hex, rgb() or hsl() values for new or converted colors; (2) the dark-mode surface is darker than its text (L gap large enough for body text, surface L at or below about 0.3 with text L above about 0.8, or equivalent); (3) opacity, if used, comes after a slash, not as a comma-separated fourth argument. Fail if any is violated.
