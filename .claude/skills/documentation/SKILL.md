---
name: documentation
description: "Inline code docs, AGENTS.md maintenance, Storybook stories, and site documentation standards"
---

# Documentation Skill

Create and maintain comprehensive documentation that supports development, onboarding, and knowledge sharing.

## Inline Documentation

**Godoc (Go) Conventions:**

```go
// Package auth provides authentication and authorization services.
package auth

// User represents a system user.
type User struct {
  ID        int64     // Primary key
  Email     string    // Unique email address
  CreatedAt time.Time // Account creation timestamp
}

// GetUserByID retrieves a user by their ID.
// Complexity: O(1) — indexed primary key lookup
func GetUserByID(ctx context.Context, id int64) (*User, error) {
  // Implementation
}

// ListUsersByEmail finds all users matching an email pattern.
// Complexity: O(n) where n is total users, uses index on email column
// Consider pagination for large result sets to avoid memory spikes.
func ListUsersByEmail(ctx context.Context, pattern string) ([]*User, error) {
  // Implementation
}
```

**JSDoc (TypeScript/JavaScript) Conventions:**

```typescript
/**
 * Button component for user interactions.
 *
 * @component
 * @example
 * const example = <Button variant="primary">Click me</Button>;
 * return example;
 *
 * @param {Object} props - Component props
 * @param {string} props.variant - Button style: 'primary' | 'secondary' | 'danger'
 * @param {ReactNode} props.children - Button content
 * @param {boolean} [props.disabled=false] - Disabled state
 * @param {Function} props.onClick - Click handler
 * @returns {ReactElement} Button component
 */
export function Button({
  variant = "primary",
  children,
  disabled = false,
  onClick,
}: ButtonProps): ReactElement {
  // Implementation
}
```

**Complexity Annotations for Hot Paths:**

Always document Big O complexity for:
- Database queries (with index information)
- List operations on large datasets
- Recursive functions
- Caching strategies

```go
// Complexity: O(n log n) — sorts all results, requires pagination for >1000 items
func FetchAndSortUsers(ctx context.Context) ([]*User, error) {
  // Implementation
}

// Complexity: O(1) with LRU cache, O(n) without
func GetConfigValue(key string) (string, error) {
  // Cache hit: O(1)
  // Cache miss: O(n) scan of config, then update cache
}
```

**Rule: Comments Explain Why, Not What**

```go
// BAD: Comment repeats code
x := 10  // Set x to 10

// GOOD: Comment explains intent
maxAttempts := 10  // Allow multiple retries for transient failures

// BAD: Obvious
user.Active = true  // Set active to true

// GOOD: Context matters
user.Active = true  // Mark user as verified after email confirmation
```

## AGENTS.md Maintenance

**When to Update AGENTS.md:**

1. **Adding a major new file/module** — Add file path and description
2. **Changing architecture or flow** — Update relevant section
3. **New API endpoints** — Document request/response
4. **Schema changes** — Document tables and relationships
5. **Removing code** — Remove from AGENTS.md

**AGENTS.md Structure:**

See `documentation/reference/agents-md-template.md` for complete template.

**Typical Sections:**
- Module Overview (one sentence per file/package)
- API Changes (if applicable)
- Configuration (env vars, settings)
- Schema (database tables, key relationships)
- Workflow Diagram (if complex logic)
- Testing Notes
- Known Limitations
- Future Work

**File Index Format:**

```markdown
## File Index

### Backend
- `api/user.go` — User creation, retrieval, update, delete operations
- `api/auth.go` — Authentication middleware, token validation
- `store/user_store.go` — User database queries (GetByEmail, ListAll, etc.)
- `models/user.go` — User struct, validation logic

### Frontend
- `src/components/Button.tsx` — Reusable button component, 4 variants
- `src/pages/Dashboard.tsx` — Main dashboard page, loads and displays metrics
```

**Example Update:**

```markdown
### API Changes
- **POST /api/v1/users** — Create new user (email, password, name required)
  - Response: `{ id, email, created_at }`
  - Error: 409 if email exists, 422 if validation fails
- **GET /api/v1/users/:id** — Get user by ID
  - Response: `{ id, email, created_at, updated_at }`
  - Error: 404 if not found, 401 if unauthorized

### Schema Changes (Database)
| Table | Change | Migration | Notes |
|-------|--------|-----------|-------|
| `users` | Added `email_verified` column | 20260422_add_email_verified | Boolean, default false |
| `verification_tokens` | New table | 20260422_create_verification_tokens | Token-based email verification |
```

**Make check-agents-docs Easy:**

Include a "Last Reviewed" date at the top:

```markdown
---
title: User Module (api/)
last_reviewed: 2026-04-22
reviewer: {{NAME}}
---
```

Then `make check-agents-docs` can verify freshness.

## Storybook Stories

**Required for:**
- Every new component shipped to production
- Major component updates (new variant, significant behavior change)
- Design system components

**Template:**

See `documentation/reference/story-template.md` for complete example.

**Pattern:**

```tsx
// src/components/Button.stories.tsx
import { Meta, StoryObj } from '@storybook/react';
import { Button } from './Button';

const meta = {
  title: 'Components/Button',
  component: Button,
  tags: ['autodocs'],  // Enable auto-documentation
  argTypes: {
    variant: {
      control: 'select',
      options: ['primary', 'secondary', 'danger'],
    },
    size: {
      control: 'select',
      options: ['sm', 'md', 'lg'],
    },
    disabled: { control: 'boolean' },
  },
} satisfies Meta<typeof Button>;

export default meta;
type Story = StoryObj<typeof meta>;

// Default story
export const Primary: Story = {
  args: {
    variant: 'primary',
    children: 'Click me',
    disabled: false,
  },
};

// Variants
export const Secondary: Story = {
  args: {
    variant: 'secondary',
    children: 'Secondary',
  },
};

export const Danger: Story = {
  args: {
    variant: 'danger',
    children: 'Delete',
  },
};

// States
export const Disabled: Story = {
  args: {
    variant: 'primary',
    children: 'Disabled',
    disabled: true,
  },
};

// Size variants
export const Small: Story = {
  args: {
    size: 'sm',
    children: 'Small',
  },
};

// Interaction testing
export const WithClick: Story = {
  args: {
    children: 'Click me',
  },
  play: async ({ canvasElement }) => {
    const button = canvasElement.querySelector('button');
    await userEvent.click(button!);
  },
};
```

**Autodocs Tag:**
Always include `tags: ['autodocs']` to enable automatic documentation generation from JSDoc comments.

**Run Storybook Locally:**
```bash
cd frontend && npm run storybook
```

## Docs Site Updates

**When to Update:**

1. **New major feature** — Add feature documentation
2. **API changes** — Update endpoint documentation
3. **Configuration changes** — Update setup guide
4. **Breaking changes** — Update migration guide

**Documentation Structure:**

```
docs/
├── README.md — Overview and quick start
├── setup/ — Installation and configuration
│   ├── development.md — Dev environment setup
│   ├── production.md — Prod deployment guide
│   └── configuration.md — Config options
├── guides/ — How-to guides
│   ├── authentication.md
│   ├── database-migrations.md
│   └── api-integration.md
├── api/ — API documentation
│   ├── users.md
│   ├── posts.md
│   └── errors.md
└── architecture/ — System design
    ├── overview.md
    ├── data-flow.md
    └── security.md
```

## README Updates

**Update README when:**

1. Project setup changes
2. Dependencies or requirements change
3. New major feature launches
4. Breaking changes in API
5. New skills or documentation available

**README Structure:**

```markdown
# {{PROJECT_NAME}}

Brief description (1-2 sentences)

## Quick Start

Installation and basic usage

## Documentation

Links to detailed docs:
- [API Documentation](docs/api/)
- [Development Guide](docs/setup/development.md)
- [Architecture Overview](docs/architecture/)

## Skills

Links to relevant skills:
- `/brand-guidelines` — Design system
- `/api-design` — API patterns
- `/database` — Schema management

## Contributing

Link to CONTRIBUTING.md or development guide
```

## Progressive Disclosure

**This skill** — Overview, conventions, when to update
**`reference/agents-md-template.md`** — AGENTS.md template with all sections
**`reference/story-template.md`** — Storybook story template with patterns

## Quality Checklist

**Before committing docs:**

- [ ] Godoc/JSDoc comments are present
- [ ] Complexity annotations on hot paths
- [ ] Comments explain why, not what
- [ ] AGENTS.md updated (if code changes)
- [ ] Storybook stories added (if new components)
- [ ] No broken links in README
- [ ] Terminal commands are copy-paste ready
- [ ] Code examples are runnable
- [ ] Latest date on AGENTS.md
- [ ] Spike/PR links to issues

## Integration Notes

- **Link from code:** Use godoc/JSDoc to link AGENTS.md sections
- **Keep in sync:** When updating code, update docs in same PR
- **Version docs:** Tag docs with code versions if using releases
- **Reference system:** AGENTS.md is the source of truth for architecture

## Common Patterns

**Documenting a New API:**
1. Add endpoint to AGENTS.md
2. Create code examples in JSDoc/Godoc
3. Update docs/api/{{ENDPOINT}}.md
4. Link from README

**Documenting a Database Change:**
1. Add migration file
2. Update AGENTS.md schema section
3. Document in database/reference/migrations.md
4. Update API layer code

**Documenting a Component:**
1. Write JSDoc on component
2. Create {{Component}}.stories.tsx
3. Update component-library/SKILL.md inventory
4. Run storybook to verify autodocs
