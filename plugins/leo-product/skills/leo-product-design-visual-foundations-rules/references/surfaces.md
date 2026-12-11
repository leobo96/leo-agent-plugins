# Surfaces

Depth comes from how surfaces meet: the radius where they nest, the shadow or border that separates them, the gradient that fades them. Interfaces that feel "off" usually fail here: mismatched nested radii, harsh solid borders, banded gradients, light-mode shadows pasted into dark mode. Express every fix in the project's styling system, with shadow and color tokens where the project keeps its design tokens.

## 1. Derive nested radii, never repeat them

`innerRadius = outerRadius − padding`. Copying the parent's radius onto the child pinches the corner gap, the most frequent giveaway of an unpolished UI. Past a `24px` gap the surfaces read as independent, so pick each radius on its merits.

```css
.dialog { border-radius: 16px; padding: 6px; }
.dialog-body { border-radius: 10px; /* 16 − 6 */ }
```

Tailwind: `rounded-3xl p-3` (24px outer, 12px gap) holds a child at `rounded-xl` (24 − 12 = 12px).

## 2. Shadows over borders for depth

A card, button or container that uses a solid border to look raised should carry a stacked translucent `box-shadow`: transparency composites with whatever is underneath, while a border color is tuned to one background. The stack is a 1px spread standing in for the border, a tight crisp layer, and a wide soft layer:

```css
:root {
  --elevation-raised: 0 0 0 1px rgb(0 0 0 / 0.05), 0 1px 3px rgb(0 0 0 / 0.05), 0 4px 10px -4px rgb(0 0 0 / 0.05);
  --elevation-raised-hover: 0 0 0 1px rgb(0 0 0 / 0.07), 0 1px 3px rgb(0 0 0 / 0.07), 0 4px 10px -4px rgb(0 0 0 / 0.08);
}
.panel { box-shadow: var(--elevation-raised); transition: box-shadow 150ms ease-out; }
.panel:hover { box-shadow: var(--elevation-raised-hover); }
```

- **Shadow** for anything that reads as raised: cards, bordered button styles, menus, popovers, dialogs, elements over mixed or image backgrounds, hover and focus lift. Transition only `box-shadow`, never `all`.
- **Border** when the line separates rather than elevates: row dividers, table gridlines, form-field edges (a visible outline is an accessibility feature), hairline rules in dense layouts.
- The lone ring `0 0 0 1px rgb(0 0 0 / 0.07)` replaces a hairline border that sits awkwardly on its background.

## 3. Dark mode: rings, and variables not classes

- Stacked depth shadows vanish on dark surfaces: under the dark theme collapse each token to one 1px white ring (`0 0 0 1px rgb(255 255 255 / 0.09)`, hover `0.14`), hooked to however the project switches themes.
- Define colors as a numbered scale of CSS variables (`--gray-1` to `--gray-12`) and swap the values under the dark selector. Never scatter `dark:` color overrides across components; point utilities at the variables (`background: var(--gray-12); color: var(--gray-1)`).

## 4. Hairlines on retina

For the borders you keep, use `--border-hairline: 1px`, set to `0.5px` in a `min-resolution: 192dpi` (or `min-device-pixel-ratio: 2`) media query, and draw dividers with it.

## 5. Gradients and fades

- Linear gradients between solid colors band visibly: use an eased gradient (multiple stops along an easing curve, e.g. from larsenwork.com/easing-gradients).
- Fade content with `mask-image: linear-gradient(to bottom, black 80%, transparent)`, not a gradient overlay: the mask works on any background.
- Never fade scrollable content: it hides what the user is scrolling toward.

## 6. Image outlines: pure black or white at 10%

Every image gets a 1px inset outline: `outline: 1px solid rgb(0 0 0 / 0.1); outline-offset: -1px;` and white at 10% in dark mode (Tailwind: `-outline-offset-1 outline-1 outline-black/10 dark:outline-white/10`). Never a tinted neutral (slate, zinc, `#111827`) and never the accent: a tinted line picks up the surface behind it and looks like grime. Use `outline`, not `border`, so the box size is unchanged.

## Symptoms and fixes

| Symptom | Fix |
|---|---|
| Corners pinch where a rounded child meets its parent | Derive the child radius (outer − padding) |
| Card looks stamped on, not raised | Replace the solid border with the layered shadow token |
| Cards disappear in dark mode | Collapse the light shadow stack to the white ring |
| Shadow hover feels laggy | The element transitions `all`: scope it to `box-shadow` |
| Stripes across a large gradient | Eased intermediate stops |
| A fade works on one background only | Rebuild it with `mask-image` |
| Image edges look dirty | Pure black or white at 10%, not a tinted outline |
| `dark:` overrides in every component | Flip a numbered variable scale at the theme root |

## Review checklist

- [ ] Inner radii derived wherever rounded surfaces nest
- [ ] Depth by shadow tokens; separation borders kept, hairline-thin on high-DPI
- [ ] Dark theme collapses every shadow stack to one white ring
- [ ] Gradients eased; fades by `mask-image`; no fade over a scroll area
- [ ] Every image has the 1px inset black/white 10% outline
- [ ] Themes flip variables, not per-component `dark:` classes

For font rendering, layout shift, focus and hover states, z-index and scrollbars, see `leo-product-design-visual-foundations-rules`.
