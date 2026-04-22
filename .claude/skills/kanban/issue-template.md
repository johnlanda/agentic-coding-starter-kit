# Issue Template

Copy this template when creating new GitHub issues. Include all relevant sections.

## Title Format

**[{{TYPE}}] {{BRIEF_DESCRIPTION}}**

Types: `[Feature]`, `[Bug]`, `[Refactor]`, `[Docs]`, `[Test]`

Examples:
- `[Feature] Add dark mode toggle to settings`
- `[Bug] Profile page crashes on missing avatar`
- `[Refactor] Extract UserService from controller`
- `[Docs] Document API authentication flow`

---

## Summary

{{ONE_OR_TWO_SENTENCE_DESCRIPTION}}

Example:
> Add a theme toggle button in the user settings menu that switches between light and dark mode. User preference should be persisted in localStorage.

---

## Context

**Why is this needed?**
- {{BACKGROUND_REASON_1}}
- {{BACKGROUND_REASON_2}}

**Related files / areas:**
- `src/components/Settings.tsx`
- `src/hooks/useTheme.ts`
- `src/styles/theme.css`

**Affected systems:**
- {{SYSTEM_1}} (e.g., Frontend UI)
- {{SYSTEM_2}} (e.g., Local Storage)

**Related issues:**
- Closes #{{NUMBER}} (if this issue fixes another)
- Related to #{{NUMBER}} (if dependent)

---

## Acceptance Criteria

Work is complete when:

- [ ] Dark mode toggle visible in settings menu
- [ ] Clicking toggle switches between light/dark CSS variables
- [ ] User preference persisted in localStorage
- [ ] Preference restored on page reload
- [ ] Both themes readable (WCAG AA contrast)
- [ ] No hardcoded colors in component
- [ ] All colors use CSS variables
- [ ] Storybook story created with both themes
- [ ] Unit tests passing
- [ ] No console errors in dark mode
- [ ] Mobile responsive (toggle visible at all breakpoints)

---

## Technical Approach

{{HOW_TO_BUILD_THIS}}

**Implementation plan:**
1. Create `useTheme` hook that manages theme state and localStorage
2. Update `theme.css` with light/dark mode CSS variables
3. Add `<ThemeToggle />` component with toggle button
4. Integrate toggle into `<Settings />` page
5. Write tests for theme persistence
6. Create Storybook stories showing both themes

**Technology choices:**
- Use CSS custom properties for theming (no Tailwind color classes)
- useState for theme state, useEffect for localStorage sync
- Respect `prefers-color-scheme` media query

**Potential challenges:**
- Flickering on page load if localStorage check is async
- Solution: Set theme in `<head>` script before render

---

## Breaking Down Work (if L or XL size)

For large issues, break into phases:

**Phase 1: Theme System Setup**
- [ ] Add CSS custom properties to theme.css
- [ ] Create useTheme hook
- [ ] Test localStorage persistence

**Phase 2: UI Component**
- [ ] Create ThemeToggle component
- [ ] Add to Settings page
- [ ] Style for light and dark modes

**Phase 3: Polish & Testing**
- [ ] Create Storybook story
- [ ] Add unit tests
- [ ] Test on mobile
- [ ] Verify accessibility

---

## Dependencies

{{THINGS_BLOCKING_THIS_WORK}}

- [ ] Depends on #{{NUMBER}} ({{DESCRIPTION}})
- [ ] Depends on {{SYSTEM}} being {{STATE}}
- [ ] Requires {{RESOURCE}} to be available

Example:
- Depends on #102 (Design system colors finalized)
- Requires design-review skill to validate color choices

---

## Out of Scope

{{THINGS_WE_ARE_NOT_DOING}}

**Not included in this issue:**
- Syncing theme preference to user account (future PR)
- Animating theme transition (separate design decision)
- Supporting browser extensions' dark mode detection
- Custom theme colors beyond light/dark binary

---

## Labels

Add these labels to organize the issue:

- `type/feature` — New feature
- `type/bug` — Bug fix
- `type/refactor` — Code quality, no feature change
- `type/docs` — Documentation
- `priority/p0` — Critical
- `priority/p1` — High
- `priority/p2` — Medium
- `size/xs` — <1 hour
- `size/s` — 1-2 hours
- `size/m` — 4-8 hours
- `size/l` — 1-3 days
- `size/xl` — 3+ days
- `area/frontend` — Frontend code
- `area/backend` — Backend code
- `area/database` — Database/schema
- `status/help-wanted` — Looking for contributor

---

## Checklist Before Marking Ready for Review

When your PR is complete:

- [ ] Acceptance criteria all met
- [ ] Code follows project style guide
- [ ] Tests written and passing
- [ ] No console errors/warnings
- [ ] AGENTS.md updated (if applicable)
- [ ] Design review passed (if UI component)
- [ ] No hardcoded values (colors, spacing, etc.)
- [ ] Documentation updated
- [ ] PR description links this issue
- [ ] Ready for code review

---

## Questions?

Link to relevant documentation:
- **Design guidelines:** `/brand-guidelines`
- **Component library:** `/component-library`
- **API design:** `/api-design`
- **Database:** `/database`
- **Testing:** See test/ directory or AGENTS.md
