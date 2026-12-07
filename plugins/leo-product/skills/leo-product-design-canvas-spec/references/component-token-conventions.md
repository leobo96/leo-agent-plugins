# Component token conventions

Shared vocabulary between `leo-design-plugin` (produces decisions) and `leo-core-plugin:leo-product-eng-typescript-rules` / `leo-core-plugin:leo-product-eng-zod-schema-rules` (consumes them).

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
The implementation skill receives token names, not values. `leo-core-plugin:leo-product-eng-typescript-rules` turns token names into typed constants; `leo-core-plugin:leo-product-eng-zod-schema-rules` turns token decisions into validated schemas. The design skill never writes those files.
