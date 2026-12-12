# Operate surfaces (app UI, tools, dashboards)

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy.

Use for authenticated, task-focused UI. Familiarity is a feature: a category-fluent user trusts it at once. The failure mode is strangeness without purpose (over-decorated buttons, display fonts in labels, invented affordances); the tool should disappear into the task.

- **Type:** one well-tuned sans often carries everything; fixed rem scale, not fluid; step ratio 1.125-1.2; prose 65-75ch, dense data and tables may run wider.
- **Color:** Restrained is the floor; accent only for primary action, current selection and state; a full state vocabulary (hover, focus, active, disabled, selected, loading, error, warning, success, info); a second neutral layer for sidebars and toolbars.
- **Layout:** responsive means structural (collapse the sidebar, responsive table), not fluid type; standard navigation (top bar, side nav, breadcrumbs, tabs, command palette); density is allowed.
- **Components:** every interactive component has default, hover, focus, active, disabled, loading and error; skeletons, not spinners over content; empty states that teach; one vocabulary for buttons, controls and icons across screens (if "save" differs in two places, one is wrong); overlays escape clipping ancestors (`<dialog>`, popover API, fixed, portal).
- **Motion:** 150-250 ms, state only, no orchestrated page-load sequences.
- **Avoid:** decorative motion, display fonts in labels or data, custom scrollbars and exotic controls, saturated accents on inactive states, a modal as the first thought (exhaust inline and progressive options).
