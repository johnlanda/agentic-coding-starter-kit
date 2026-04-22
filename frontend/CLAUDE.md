# CLAUDE.md — Frontend

## Tech Stack

- **Framework:** React 18+
- **Language:** TypeScript
- **Styling:** Tailwind CSS + CSS Modules (TODO: Specify preference)
- **Build Tool:** Vite
- **Package Manager:** npm
- **Testing:** Vitest + React Testing Library (TODO: Confirm testing setup)
- **Component Library:** TODO: Storybook (required for all components)

## Component Conventions

- **Design System:** All components must use the established design system
  - Reference: [`DESIGN_SYSTEM.md`](../DESIGN_SYSTEM.md)
  - Use brand guidelines skill for color/typography decisions: `/brand-guidelines`
- **No Hardcoded Colors:** All colors must come from `status-colors.ts` or Tailwind config
- **Accessibility:** Components must meet WCAG 2.1 AA standards
- **Props Documentation:** Use TypeScript interfaces with JSDoc comments
- **Stories Required:** Every component must have a `.stories.tsx` file in Storybook

## Commands

| Command | Purpose |
|---------|---------|
| `npm run dev` | Start dev server (HMR enabled) |
| `npm run build` | Production build |
| `npm run preview` | Preview production build locally |
| `npm run storybook` | Start Storybook at :6006 |
| `npx tsc --noEmit` | Type check without building |
| `npm run lint` | Run ESLint |
| `npm run test` | Run test suite |

## Key Directories

```
frontend/
├── src/
│   ├── components/             # Reusable UI components
│   ├── pages/                  # Page-level components
│   ├── hooks/                  # Custom React hooks
│   ├── services/               # API clients, utilities
│   ├── styles/                 # Global styles, design tokens
│   ├── types/                  # TypeScript type definitions
│   └── App.tsx                 # Root component
├── .storybook/                 # Storybook configuration
└── package.json
```

## Design System Reference

- **Brand Guidelines:** Use the `/brand-guidelines` skill for design decisions
- **Color Palette:** Define in `src/styles/status-colors.ts` — never hardcode hex values
- **Typography:** Document font scales and weights in design system docs
- **Component Audit:** See `frontend/AGENTS.md` for component inventory

## After Component Changes

Always run `/design-review` after modifying any component to verify:
- Design system compliance
- Brand consistency
- Accessibility requirements
- Storybook story presence
