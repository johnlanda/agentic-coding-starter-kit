---
name: component-library
description: "Design system component inventory, usage patterns, and progressive disclosure reference"
---

# Component Library

Reference for reusable UI components and when to use each. Detailed usage patterns in `reference/` subdirectory.

## Component Inventory

| Component | Purpose | When to Use |
|-----------|---------|------------|
| **Button** | Primary interaction | CTAs, form submission, navigation |
| **Card** | Content container | Dashboard tiles, list items, grouped content |
| **DataTable** | Tabular data display | Lists, analytics, bulk actions |
| **Badge** | Status/category label | Status indicators, tags, filters |
| **Modal** | Focused dialog | Confirmations, forms, alerts |
| **Form** | Input collection | Registration, settings, configuration |
| **Input** | Text/number entry | Forms, search bars, filters |
| **Select** | Dropdown choice | Dropdowns, category selection |
| **EmptyState** | No data message | When list/table is empty |
| **PageHeader** | Page title & meta | Page top, breadcrumbs, actions |
| **Alert** | Informational message | Errors, warnings, success, info |
| **Breadcrumb** | Navigation path | Multi-level navigation, hierarchy |
| **Tabs** | Content sections | Organize related content |
| **Spinner** | Loading indicator | Async operations, data fetching |
| **Tooltip** | Contextual hint | Icon tooltips, help text |
| **Avatar** | User/identity image | Profile pics, team displays |

## Usage Guidelines

**Do Not Reinvent:** Before creating a new component, check the inventory. Use existing components with props/variants.

**Props First:** Customize via props before duplicating:
- `<Button variant="primary" size="lg" disabled>` ✓
- Create new Button variant ✗

**Composition:** Combine components for complex UI:
```tsx
<Card>
  <PageHeader title="Users" />
  <DataTable data={users} />
</Card>
```

**Accessibility:** All components include:
- ARIA labels and roles
- Keyboard navigation
- Focus management
- Color contrast (WCAG AA)

## What's in `reference/`?

Deep-dive guides for specific use cases:

- **`forms.md`** — Form patterns, validation, layout, best practices
- **`data-display.md`** — Tables, cards, lists, pagination, filtering
- **`navigation.md`** — Breadcrumbs, tabs, sidebar, menu patterns

**Usage:** Read progressive disclosure docs when you need detailed guidance.

## Component Location

- **Source:** `src/components/` (one folder per component)
- **Types:** `src/types/` (shared type definitions)
- **Styles:** `src/styles/theme.css` (brand tokens) + component scoped CSS
- **Stories:** `src/components/ComponentName/ComponentName.stories.tsx`
- **Tests:** `src/components/ComponentName/ComponentName.test.tsx`

## Creating New Components

1. **Check inventory** — Does a similar component exist?
2. **Create folder:** `src/components/NewComponent/`
3. **Files:**
   - `index.tsx` — Component logic
   - `types.ts` — Props interface
   - `styles.module.css` or inline styled-components
   - `NewComponent.stories.tsx` — Storybook story with autodocs tag
   - `NewComponent.test.tsx` — Unit tests
4. **Export:** Add to `src/components/index.ts`
5. **Review:** Run `make check-design` and `/design-review`

## Design System Contract

Every component must:

- Use brand colors via CSS variables
- Respect 4px spacing grid
- Support light & dark modes
- Include TypeScript props interface
- Have Storybook stories with autodocs
- Pass accessibility audit (axe DevTools)
- Document complex behavior in JSDoc

## Theming & Customization

**CSS Variables (Preferred):**
```tsx
const Button = ({ variant = "primary" }) => (
  <button style={{ backgroundColor: `var(--color-${variant})` }}>
    Click
  </button>
);
```

**Tailwind (If Using):**
```tsx
<div className={`bg-${variant} text-white`} /> // Avoid dynamic class names
// Use:
<div className={`bg-primary text-white`} /> // Static, predictable
```

## Progressive Disclosure

**This file** — Quick overview and inventory
**`reference/forms.md`** — Form patterns, validation, complex layouts
**`reference/data-display.md`** — DataTable, Card grid, list patterns
**`reference/navigation.md`** — Breadcrumbs, tabs, hierarchy

Read references for deep dives on specific components or patterns.

## Quick Links

- **Storybook:** `cd frontend && npm run storybook`
- **Brand guidelines:** `/brand-guidelines`
- **Design review:** `/design-review`
- **Component source:** `src/components/`
- **Type definitions:** `src/types/`

## Common Questions

**Q: When do I create a new component vs. using a variant?**
A: Variants are for visual differences (size, color, state). Create a new component when structure/behavior differs.

**Q: Can I use HTML elements directly (e.g., `<button>`)?**
A: Only in component internals. In pages/features, always compose from the library.

**Q: How do I customize spacing?**
A: Use CSS classes (e.g., `className="p-lg mb-md"`) or inline style with `--spacing-*` variables.

**Q: Do I need a story for my component?**
A: Yes. Every component shipped should have a `.stories.tsx` with autodocs tag.
