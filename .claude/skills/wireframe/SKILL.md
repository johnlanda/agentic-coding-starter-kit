---
name: wireframe
description: "Generate interactive HTML wireframes for design exploration and feature layouts"
---

# Wireframe Skill

Generate self-contained HTML wireframes for new features, designs, and layout exploration. Perfect for design conversations, user feedback, and cross-team alignment.

## Output Format

**Self-Contained HTML File**
- Single `.html` file with no external dependencies (except CDN scripts)
- Loads React, component library, and theme via CDN
- Includes theme toggle for light/dark mode testing
- Responsive and mobile-friendly
- File naming: `wireframe-{{FEATURE_NAME}}-{{DATE}}.html`

**Example:** `wireframe-user-dashboard-2026-04-22.html`

## Rendering Modes

### Structural (Grayscale)

For layout debate and information architecture. Uses neutral colors, no brand styling.

```html
<!-- Wireframe with grayscale layout -->
<div style="background: #f5f5f5; border: 1px solid #ddd;">
  <!-- Simple structure, no brand colors -->
</div>
```

**When to use:** Early design phase, layout reviews, information architecture feedback

### Themed (Brand Colors)

Full design system styling with brand colors, typography, and components. Ready for design review.

```html
<!-- Wireframe with brand styling -->
<div style="background: var(--color-surface); border: 1px solid var(--color-border);">
  <!-- Full design system applied -->
</div>
```

**When to use:** Design refinement, color/typography feedback, stakeholder presentations

## Template Usage

Use `template.html` as the starting point. Provides:

1. **HTML Scaffold** — Basic page structure with viewport meta tags
2. **React via CDN** — Access to React + JSX-like syntax
3. **Theme Variables** — CSS custom properties for colors, spacing, typography
4. **Theme Toggle** — Switch light/dark mode in the UI
5. **Placeholder Sections** — Header, sidebar, main content area

**Getting Started:**
```bash
cp wireframe/template.html wireframe-my-feature.html
# Edit template.html in a text editor or pass to Claude
# Open in browser to view
```

## Component Mapping

**Wireframe Components → Production Components**

| Wireframe | Production | Notes |
|-----------|-----------|-------|
| `<button>` with `.btn-primary` class | `<Button variant="primary">` | Use Button component in production |
| `<div className="card">` | `<Card>` | Reuse Card component |
| `<div className="badge success">` | `<Badge variant="success">` | Use Badge with semantic variant |
| `<table>` with basic styling | `<DataTable>` | Use DataTable for actual data |
| `<input>` | `<Input>` | Use form component with validation |
| `<select>` | `<Select>` | Use Select with options array |
| Raw HTML elements | Composed components | Build from library, not HTML |

## Annotation System

Number design decisions and explain reasoning.

```html
<!-- Use callout boxes for annotations -->
<div style="background: #fef3c7; padding: 12px; border-left: 4px solid #f59e0b;">
  <strong>[1]</strong> Empty state shown when no data exists
  <br/>
  <strong>[2]</strong> Action buttons grouped in top-right for discoverability
  <br/>
  <strong>[3]</strong> Sorting/filtering controls above table for progressive disclosure
</div>
```

**Annotation Key Sections:**
- Layout decisions (grid, sections, hierarchy)
- Component choices and interactions
- Data handling (empty states, loading, errors)
- Responsive behavior (mobile, tablet, desktop)
- User flows (click sequences, transitions)

## Output Conventions

**Filename Pattern:**
```
wireframe-{feature-name}-{date}.html
```

Examples:
- `wireframe-user-dashboard-2026-04-22.html`
- `wireframe-payment-flow-2026-04-22.html`
- `wireframe-settings-modal-2026-04-22.html`

**Directory:**
Store wireframes in `/wireframes/` directory at project root or in `/docs/wireframes/`.

**Metadata (in HTML):**
```html
<!--
  Wireframe: User Dashboard
  Date: 2026-04-22
  Purpose: Explore layout for main user dashboard
  Rendering: Themed (brand colors)
  Responsive: Mobile-first, tested at 320px, 768px, 1024px
  Annotations: Yes (numbered callouts explaining design)
-->
```

## Wireframing Workflow

1. **Explore Structure** → Use structural/grayscale mode, focus on layout
2. **Refine Components** → Apply theme, choose components, test responsive
3. **Annotate Decisions** → Add numbered callouts explaining key choices
4. **Share for Feedback** → Distribute `.html` file for stakeholder review
5. **Iterate** → Collect feedback, update wireframe, redistribute
6. **Handoff to Dev** → Create GitHub issue with component mapping and specs

## Mobile-First Approach

**Wireframe at Multiple Breakpoints:**

```html
<style media="(max-width: 640px)">
  /* Mobile: 320px - 640px */
  .sidebar { display: none; }
  .main { width: 100%; }
</style>

<style media="(min-width: 641px) and (max-width: 1024px)">
  /* Tablet: 641px - 1024px */
  .sidebar { width: 200px; }
</style>

<style media="(min-width: 1025px)">
  /* Desktop: 1025px+ */
  .sidebar { width: 256px; }
</style>
```

## Theme Toggle Implementation

Include a toggle button in the wireframe for testing light/dark modes:

```html
<button id="theme-toggle" style="position: fixed; top: 1rem; right: 1rem;">
  Toggle Dark Mode
</button>

<script>
  document.getElementById('theme-toggle').addEventListener('click', () => {
    document.documentElement.style.colorScheme = 
      document.documentElement.style.colorScheme === 'dark' ? 'light' : 'dark';
  });
</script>
```

## Common Patterns

**Empty State:**
```html
<div style="text-align: center; padding: 48px 24px;">
  <div style="font-size: 48px; margin-bottom: 16px;">📭</div>
  <h3>No items yet</h3>
  <p style="color: var(--color-text-secondary); margin-bottom: 24px;">
    Create your first item to get started
  </p>
  <button class="btn-primary">Create Item</button>
</div>
```

**Loading State:**
```html
<div style="animation: pulse 2s infinite;">
  <div style="background: var(--color-skeleton); height: 20px; margin-bottom: 12px;"></div>
  <div style="background: var(--color-skeleton); height: 20px; margin-bottom: 12px;"></div>
</div>
```

**Data Table:**
```html
<table style="width: 100%; border-collapse: collapse;">
  <thead style="background: var(--color-surface); border-bottom: 1px solid var(--color-border);">
    <tr>
      <th style="padding: 12px; text-align: left;">Name</th>
      <th style="padding: 12px; text-align: left;">Email</th>
      <th style="padding: 12px; text-align: left;">Status</th>
    </tr>
  </thead>
  <tbody>
    {/* Data rows */}
  </tbody>
</table>
```

## Quality Checklist

- [ ] HTML is valid (use W3C validator)
- [ ] Responsive (tested at 320px, 768px, 1024px)
- [ ] Dark mode toggle works
- [ ] All interactive elements have hover states
- [ ] Typography uses brand font sizes
- [ ] Colors use CSS variables, not hardcoded hex
- [ ] Spacing follows 4px grid system
- [ ] Annotations explain key design decisions
- [ ] Filename follows convention
- [ ] Contains metadata comment
- [ ] No console errors (check DevTools)

## Integration with Design System

- **Use theme.css variables** — `var(--color-primary)`, `var(--spacing-lg)`
- **Follow component patterns** — Match Button, Card, Input patterns from production
- **Test accessibility** — Use Lighthouse DevTools audit
- **Reference brand-guidelines** — Colors, typography, spacing
- **Map to production components** — Document which wireframe element maps to which component

## Tips

- Start with structure in grayscale, add color later
- Keep annotations concise; save details for specs
- Test on real mobile devices, not just browser resize
- Use realistic content, not Lorem ipsum (helps surface issues)
- Export PDF for static documentation if needed
- Version wireframes: `wireframe-feature-v1.html`, `wireframe-feature-v2.html`
