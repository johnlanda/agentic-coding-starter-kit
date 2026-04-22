---
name: brand-guidelines
description: "UI design system: colors, typography, spacing, components, and theming conventions"
---

# Brand Guidelines

Reference for visual consistency across {{PROJECT_NAME}}. Establish the design system baseline before implementing components.

## Brand Concept

{{BRAND_CONCEPT_DESCRIPTION}}

**Guiding Principle:** {{DESIGN_PHILOSOPHY}}

**Target Aesthetic:** {{VISUAL_STYLE}} (e.g., "modern minimal", "warm & approachable", "technical & precise")

## Primary Palette

| Token | Light Mode | Dark Mode | Usage |
|-------|-----------|----------|-------|
| `primary` | `#2563EB` | `#60A5FA` | CTAs, brand accent, active states |
| `secondary` | `#7C3AED` | `#A78BFA` | Secondary actions, hover states |
| `success` | `#10B981` | `#34D399` | Positive feedback, approval states |
| `warning` | `#F59E0B` | `#FBBF24` | Caution, alerts, pending states |
| `error` | `#EF4444` | `#F87171` | Errors, destructive actions, failures |
| `background` | `#FFFFFF` | `#0F172A` | Page/container background |
| `surface` | `#F8FAFC` | `#1E293B` | Cards, panels, elevated surfaces |
| `border` | `#E2E8F0` | `#334155` | Dividers, input borders, edges |
| `text-primary` | `#1E293B` | `#F1F5F9` | Body text, primary content |
| `text-secondary` | `#64748B` | `#CBD5E1` | Labels, descriptions, muted text |
| `muted` | `#94A3B8` | `#475569` | Disabled states, secondary UI |

### Semantic Extensions

- **Focus Ring:** `#2563EB` (light), `#60A5FA` (dark) — keyboard navigation outline
- **Skeleton/Placeholder:** `#E2E8F0` (light), `#334155` (dark) — loading states
- **Overlay:** `rgba(0,0,0,0.5)` (light), `rgba(0,0,0,0.7)` (dark) — modals, dropdowns

## Typography

**Font Family:**
- Headlines (H1–H4): `{{HEADLINE_FONT}}` (e.g., "Inter, system-ui")
- Body Text: `{{BODY_FONT}}` (e.g., "Inter, system-ui")
- Monospace: `"Fira Code", "Courier New"` — code blocks, timestamps

**Scale:**
| Role | Size | Line Height | Weight |
|------|------|-------------|--------|
| H1 | 32px | 1.2 | 700 |
| H2 | 24px | 1.25 | 700 |
| H3 | 20px | 1.3 | 600 |
| H4 | 16px | 1.4 | 600 |
| Body | 14px | 1.5 | 400 |
| Small | 12px | 1.4 | 400 |
| Micro | 11px | 1.3 | 500 |

## Spacing

**4px Grid System** — all spacing must be a multiple of 4px.

| Scale | Value | Usage |
|-------|-------|-------|
| xs | 4px | Tight component spacing (icons within buttons) |
| sm | 8px | Small gutters (form groups, list items) |
| md | 12px | Standard padding (card content) |
| lg | 16px | Card padding, section spacing |
| xl | 24px | Major sections, page margins |
| 2xl | 32px | Large layouts, page gutters |
| 3xl | 48px | Full-width sections |

## Border Radius

- **Small (2px):** form inputs, small tags
- **Medium (6px):** buttons, cards, modals
- **Large (12px):** large containers, hero sections
- **Full (9999px):** avatars, pills, badges

## Shadows & Elevation

| Level | CSS | Usage |
|-------|-----|-------|
| Subtle | `0 1px 2px rgba(0,0,0,0.05)` | Hover states, soft separation |
| Standard | `0 4px 6px rgba(0,0,0,0.1)` | Default cards, modals |
| Elevated | `0 10px 25px rgba(0,0,0,0.15)` | Floating panels, dropdowns |

Adjust opacity for dark mode: `rgba(0,0,0,0.3)` (subtle), `rgba(0,0,0,0.5)` (standard), `rgba(0,0,0,0.7)` (elevated).

## Dark Mode

**Principles:**
- Reduce contrast for eye comfort; maintain readability (4.5:1 minimum for text)
- Use darker backgrounds (#0F172A, #1E293B) not pure black
- Elevate surfaces with slightly lighter tones (#334155, #475569) for depth
- All color changes via CSS variables, never hardcoded hex
- Test with forced dark mode in browser DevTools

**Transition:** Smooth `color 0.2s ease, background-color 0.2s ease`

## Component Patterns

### Button
- **Primary:** `background: var(--color-primary)`, `color: white`, rounded 6px
- **Secondary:** `background: var(--color-surface)`, `border: 1px var(--color-border)`
- **Disabled:** `opacity: 0.5`, `cursor: not-allowed`
- **Sizes:** sm (28px), md (36px), lg (44px)

### Card
- **Background:** `var(--color-surface)`
- **Padding:** 16px (lg spacing)
- **Border:** `1px solid var(--color-border)`
- **Border Radius:** 6px
- **Shadow:** standard elevation

### Badge
- **Padding:** 4px 8px (xs/sm spacing)
- **Font Size:** 12px
- **Border Radius:** 9999px (full pill)
- **Background & Text:** semantic colors (success, warning, error)

### Form Input
- **Border:** `1px solid var(--color-border)`
- **Background:** `var(--color-background)`
- **Padding:** 8px 12px (sm/md spacing)
- **Focus Ring:** `2px solid var(--color-primary)` with 2px offset
- **Border Radius:** 2px

## Design Values

1. {{VALUE_1}} — (e.g., "Clarity" — minimize cognitive load)
2. {{VALUE_2}} — (e.g., "Accessibility" — WCAG AA standard)
3. {{VALUE_3}} — (e.g., "Consistency" — design system adherence)
4. {{VALUE_4}} — (e.g., "Efficiency" — progressive disclosure)

## Integration Notes

- **Use with `/design-review`:** Run after component modifications to verify compliance
- **Use with `/wireframe`:** Apply brand palette and typography when rendering mockups
- **Reference in code:** Create `src/styles/theme.css` with CSS custom properties for all tokens
- **Storybook:** Showcase brand colors and typography in stories/Tokens.stories.tsx

## When to Update

- Adding new color (semantic, status, or state)
- Changing font family or scale
- Revising spacing conventions
- Updating component patterns or design values

**Process:** Update this guide → regenerate CSS variables → test in dark mode → PR review → merge
