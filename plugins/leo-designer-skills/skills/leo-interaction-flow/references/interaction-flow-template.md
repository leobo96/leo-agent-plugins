# Interaction flow template

```markdown
# Interaction flow: <flow name>

## Trigger
What starts this flow.

## States
| State | User sees | Available actions |
|-------|-----------|-------------------|
| ...   | ...       | ...               |

## Transitions
| From | To | Cause | Guard condition |
|------|----|-------|-----------------|
| ...  | ...| ...   | ...             |

## Edge cases
- **Network error:** ...
- **Invalid input:** ...
- **Timeout:** ...
- **User abandons mid-flow:** ...

## Completion
What "done" looks like and where the user lands.

## Accessibility
- Focus management through state changes: ...
- Screen-reader announcements: ...
```
