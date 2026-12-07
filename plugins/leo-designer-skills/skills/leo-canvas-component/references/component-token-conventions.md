# Component token conventions

Shared vocabulary between `leo-design-plugin` (produces decisions) and `leo-common-skills:leo-typescript-core` / `leo-common-skills:leo-zod-schemas` (consumes them).

## Token naming
```
<category>-<element>-<property>-<size|scale>
```

Examples: `color-primary-text-default`, `space-component-padding-md`, `radius-button-lg`.

## Categories
| Category | Holds | Example |
|----------|-------|---------|
| `color` | brand, surface, text, border | `color-primary-text-default` |
| `space` | padding, margin, gap | `space-component-padding-md` |
| `radius` | border-radius | `radius-button-lg` |
| `shadow` | elevation, outline | `shadow-card-md` |
| `type` | font-size, line-height, letter-spacing | `type-heading-lg` |

## Provenance
- **semantics** — the token exists for a named reason (e.g. `color-error-text-default` means "text that signals an error"). Change the reason, change all consumers.
- **raw** — the token is a bare value without intent (e.g. `#000000`). Do not create raw tokens in new designs; convert existing raw tokens to semantic ones before they spread.

## Consumption
The implementation skill receives token names, not values. `leo-common-skills:leo-typescript-core` turns token names into typed constants; `leo-common-skills:leo-zod-schemas` turns token decisions into validated schemas. The design skill never writes those files.
