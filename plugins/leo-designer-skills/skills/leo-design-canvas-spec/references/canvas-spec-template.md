# Canvas spec template

Copy this structure into a new canvas document:

```markdown
# Canvas spec: <component name>

## Purpose
One sentence: what the component does for the user.

## Slots
| Slot | Accepts | Default when empty |
|------|---------|--------------------|
| ...  | ...     | ...                |

## Props
| Prop | Type | Default | Layout-changing? |
|------|------|---------|------------------|
| ...  | ...  | ...     | ...              |

## Responsive behavior
| Breakpoint | Slots shown | Layout change |
|------------|-------------|---------------|
| mobile     | ...         | ...           |
| tablet     | ...         | ...           |
| desktop    | ...         | ...           |

## Variants
| Variant | Visual difference | Behavioral difference |
|---------|-------------------|-----------------------|
| ...     | ...               | ...                   |

## Edge cases
- **Empty:** ...
- **Error:** ...
- **Loading:** ...
- **Disabled:** ...
- **Overflow:** ...

## Accessibility
- Keyboard: ...
- ARIA: ...
- Focus order: ...
- Contrast: ...

## Token decisions
| Token | Value | Provenance (semantics / raw) |
|-------|-------|------------------------------|
| ...   | ...   | ...                          |
```
