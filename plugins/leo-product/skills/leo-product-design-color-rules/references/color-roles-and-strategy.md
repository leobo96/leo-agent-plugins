# Color roles and strategy

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy.

Use when adding or auditing color on an existing UI without replacing its identity (a new identity goes through `leo-product-design-ui-prototype-design`).

- **Audit first:** confirmed brand colors, current surface, text, action and semantic roles, places where grayscale hides hierarchy or state, contrast failures, color-only communication, light/dark and data-viz needs.
- **Name the strategy before editing:** emotional temperature, dominant relationship, contrast range, dosage. Operate and Read surfaces use color to encode action, selection, status and hierarchy, so rarity gives an accent its force; Persuade may let color own large regions.
- **Build roles, not swatches:** canvas and elevated surfaces; primary and secondary text; action, focus, selection; borders; success, warning, error, info; data categories.
- **Apply at system scale:** the strongest color owns a deliberate region or role; keep the primary action's color off decoration; derive secondary text on colored surfaces from that hue; data needs lightness, shape, label or pattern beyond hue; dark mode is composed (explicit elevation and contrast), never an inverted light theme; semantic tokens remap per theme.
- **Contrast:** body 4.5:1, large text 3:1, controls, icons and focus 3:1; check all states, overlays, text on images, disabled content and both themes; simulate color-vision deficiency; prefer explicit colors over translucent overlay chains. In OKLCH ramps reduce chroma near white and black.
- **Verify:** every color has a stable role, attention lands on the intended action, the palette holds in quiet, dense, error and empty states, and it is recognizably this product.
