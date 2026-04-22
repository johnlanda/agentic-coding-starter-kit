# AGENTS.md — Frontend

## Scope

This document covers all frontend components, pages, hooks, utilities, and styling. Refer here when adding UI features, modifying the component library, or implementing design system changes.

## File Index

### Core Application
| File | Purpose |
|------|---------|
| `src/App.tsx` | Root component, routing setup |
| `src/main.tsx` | Application entrypoint |
| `src/router.tsx` | TODO: Route definitions |

### Components
| Directory | Purpose |
|-----------|---------|
| `src/components/Button/` | TODO: Primary button component |
| `src/components/Form/` | TODO: Form input components |
| `src/components/Layout/` | TODO: Page layout wrappers |
| `src/components/Modal/` | TODO: Modal dialog component |

### Pages
| File | Purpose |
|------|---------|
| `src/pages/Home.tsx` | TODO: Landing page |
| `src/pages/Dashboard.tsx` | TODO: Main dashboard |
| `src/pages/Settings.tsx` | TODO: Settings/configuration page |

### Hooks
| File | Purpose |
|------|---------|
| `src/hooks/useApi.ts` | TODO: API data fetching |
| `src/hooks/usePagination.ts` | TODO: Pagination state |
| `src/hooks/useNotification.ts` | TODO: Toast/notification system |

### Services & Utilities
| File | Purpose |
|------|---------|
| `src/services/api.ts` | TODO: API client |
| `src/services/auth.ts` | TODO: Authentication logic |
| `src/styles/status-colors.ts` | Color palette (single source of truth) |

## Key Types

```typescript
// TODO: Define key TypeScript interfaces
interface PageProps {
  // Component props
}

interface ApiResponse<T> {
  data: T;
  error?: string;
}
```

## Change Patterns

### Adding a New Page
1. Create `src/pages/YourPage.tsx`
2. Add route to `src/router.tsx`
3. Add navigation link in appropriate layout component
4. Create corresponding Storybook story at `src/pages/YourPage.stories.tsx`
5. Run `/design-review` to verify compliance

### Adding a New Component
1. Create directory: `src/components/YourComponent/`
2. Add `YourComponent.tsx` with JSDoc comments
3. Create `YourComponent.stories.tsx` for Storybook
4. Add type definitions if needed
5. Update this file index with the new component
6. Run `/design-review` to verify compliance

### Modifying Color/Status Styling
1. Update `src/styles/status-colors.ts` (single source of truth)
2. Never hardcode hex colors in components
3. Import colors from the status file
4. Update Storybook stories to reflect changes
5. Run `npm run storybook` to verify visually

### Adding a New Hook
1. Create `src/hooks/useYourHook.ts`
2. Add comprehensive JSDoc with usage example
3. Export from `src/hooks/index.ts`
4. Update this file index
5. Add tests in `src/hooks/useYourHook.test.ts`

## Design System
All components must adhere to the design system. For guidance:
- Run `/brand-guidelines` for brand compliance
- Reference `DESIGN_SYSTEM.md` in root
- Review Storybook: `npm run storybook`
- Never modify colors without updating `status-colors.ts`

## Before Committing
- `npx tsc --noEmit` passes
- `npm run lint` passes
- All `.stories.tsx` files exist for components
- Design review complete: `/design-review`
