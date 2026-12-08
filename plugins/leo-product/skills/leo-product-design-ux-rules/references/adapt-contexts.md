# Adapting a design to another context

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy.

Use when a screen designed for one context (device, input, connection) must work in another. Adapting is rethinking the experience, not scaling pixels. Web only.

First list the source assumptions (screen, input, connection) and the target (device, input, orientation, connection, glance vs focus), then what will not fit, not work, or feel foreign.

- **Desktop to mobile:** single column, full-width components, bottom navigation, bottom sheets instead of dropdowns, controls in thumb reach, 44x44 px touch targets with no hover dependence, progressive disclosure, 16 px minimum text, shorter copy, sticky context header, always a back path.
- **Tablet:** two-column and master-detail, side panels, adapt to orientation, support touch and pointer together.
- **Mobile to desktop:** use horizontal space with persistent side navigation, several panels, max-width so nothing stretches to 4K, hover details, keyboard shortcuts, context menus, drag and drop, multi-select, more upfront information and richer tables.
- **Print:** drop navigation and chrome, readable type, links shown, page-break control.
- **Slow or offline:** skeletons, optimistic UI, adaptive loading.
