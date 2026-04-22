---
name: design-review
description: "Post-modification compliance checker: verify components follow brand-guidelines and design system"
---

# Design Review

Run this skill after modifying any frontend component or page to ensure compliance with brand guidelines and design system standards.

## Color Compliance

**Rule:** Never hardcode hex colors. All colors must use CSS variables.

**Violations:**
- `color: "#2563EB"` ❌
- `background: "rgb(37, 99, 235)"` ❌
- `fill="blue"` ❌

**Correct:**
- `color: var(--color-primary)` ✓
- `background: var(--color-surface)` ✓
- `fill="currentColor"` ✓

**Reference:** `src/styles/theme.css` (or `_variables.css`) defines all tokens:
- `--color-primary`, `--color-secondary`, `--color-success`, etc.
- `--color-background`, `--color-surface`, `--color-border`
- `--color-text-primary`, `--color-text-secondary`, `--color-muted`

## Component Usage

**Rule:** Use design system components, not raw HTML elements.

**Anti-Pattern:**
```tsx
// Don't do this
<div className="p-4 bg-blue-500 rounded">Click me</div>
```

**Correct:**
```tsx
// Do this
<Button variant="primary" size="md">Click me</Button>
```

**Approved Components:** Button, Card, Badge, Modal, DataTable, Form, Input, Select, EmptyState, PageHeader, Breadcrumb, Tabs, Alert.

**New Component?** Create it in `src/components/`, add TypeScript types, write `.stories.tsx`, run `npm run storybook` to verify.

## Spacing & Layout

**Rule:** All spacing must use the 4px grid system (multiples of 4px).

**Valid:** 4px, 8px, 12px, 16px, 24px, 32px, 48px
**Invalid:** 5px, 10px, 14px, 18px, 22px

**Implementation:**
```tsx
<div className="p-lg">     {/* 16px padding */}
  <Card className="mb-xl"> {/* 24px margin-bottom */}
    Content
  </Card>
</div>
```

**Or CSS:**
```css
padding: var(--spacing-lg);      /* 16px */
margin-bottom: var(--spacing-xl); /* 24px */
```

**Page Structure:**
- Top-level page padding: `--spacing-xl` (24px) or `--spacing-2xl` (32px)
- Card padding: `--spacing-lg` (16px)
- Form group spacing: `--spacing-md` (12px) or `--spacing-lg` (16px)
- Icon/text pairs: `--spacing-sm` (8px) or `--spacing-xs` (4px)

## Dark Mode

**Rule:** All colors must respond to the system/user dark mode preference.

**Implementation:**
```css
:root {
  --color-primary: #2563EB;
  --color-text-primary: #1E293B;
}

@media (prefers-color-scheme: dark) {
  :root {
    --color-primary: #60A5FA;
    --color-text-primary: #F1F5F9;
  }
}
```

**Test:** Open DevTools → toggle "Emulate CSS media feature prefers-color-scheme"

**Verify:** Light mode and dark mode must both be readable; ensure text contrast ≥ 4.5:1.

## Storybook

**Rule:** New components MUST have stories with autodocs tag.

**Template:**
```tsx
// src/components/Button.stories.tsx
import { Meta, StoryObj } from '@storybook/react';
import { Button } from './Button';

const meta = {
  title: 'Components/Button',
  component: Button,
  tags: ['autodocs'],
} satisfies Meta<typeof Button>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Primary: Story = {
  args: { variant: 'primary', children: 'Click me' },
};

export const Secondary: Story = {
  args: { variant: 'secondary', children: 'Secondary' },
};
```

**Build & preview:** `cd frontend && npm run storybook`

## Common Anti-Patterns

| Anti-Pattern | Why Bad | Good |
|---|---|---|
| `style={{ color: "#2563EB" }}` | Hardcoded color, breaks dark mode | `style={{ color: "var(--color-primary)" }}` |
| `<div className="flex gap-5">` | Non-standard spacing (5px) | `<div className="flex gap-md">` or `flex gap-[--spacing-md]` |
| `border-blue-600` | Hardcoded Tailwind, not brand | `border-primary` (custom color class) |
| `<div>Status: Active</div>` | No semantic styling | `<Badge variant="success">Active</Badge>` |
| Raw `<input>` elements | No styling/accessibility | `<Input label="Name" />` from design system |
| `opacity: 0.4` for disabled | Not brand-consistent | Use `disabled` prop → Button applies correct styles |
| Shadow: `shadow-lg` | Tailwind values differ from brand | `box-shadow: var(--shadow-standard)` |
| No focus outline | Keyboard navigation inaccessible | `:focus { outline: 2px solid var(--color-primary); }` |

## How to Run

1. **After component modification or creation:**
   ```bash
   /design-review
   ```

2. **Automated check (CI/CD):**
   ```bash
   make check-design
   ```

3. **Manual inspection:**
   - Search codebase for `#[0-9A-F]{6}` (hex colors)
   - Search for `rgb(`, `rgba(`
   - Verify `.stories.tsx` exists for new components
   - Test dark mode in DevTools

## Compliance Checklist

- [ ] No hardcoded hex colors or RGB values
- [ ] All colors use CSS variables from theme
- [ ] Spacing uses 4px grid (4, 8, 12, 16, 24, 32, 48px)
- [ ] Dark mode works (test with `prefers-color-scheme: dark`)
- [ ] Focus states visible (keyboard navigation outline)
- [ ] Component uses design system (Button, Card, Badge, etc.)
- [ ] New components have `.stories.tsx` with autodocs
- [ ] Text contrast ≥ 4.5:1 (test with DevTools Lighthouse)
- [ ] Hover/active states use semantic colors
- [ ] Disabled states have `opacity: 0.5` or muted color

## References

- **Brand guidelines:** `/brand-guidelines`
- **Component library:** `/component-library`
- **Storybook:** `cd frontend && npm run storybook`
- **Color tokens:** `src/styles/theme.css`
- **Spacing tokens:** `src/styles/spacing.css` or in theme
