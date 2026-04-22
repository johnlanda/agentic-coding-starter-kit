# Storybook Story Template

Template for creating Storybook stories (.stories.tsx) for React components.

---

```tsx
import { Meta, StoryObj } from '@storybook/react';
import { Button } from './Button';

/**
 * Button component for user interactions.
 *
 * Supports multiple variants (primary, secondary, danger) and sizes (sm, md, lg).
 * Fully accessible with keyboard navigation and ARIA labels.
 */
const meta = {
  title: 'Components/Button',
  component: Button,
  tags: ['autodocs'], // Enable auto-documentation from JSDoc
  parameters: {
    docs: {
      description: {
        component: 'A flexible button component for all user interactions. Supports multiple visual variants and sizes to match design system specifications.',
      },
    },
  },
  argTypes: {
    variant: {
      control: 'select',
      options: ['primary', 'secondary', 'danger'],
      description: 'Visual style variant',
      table: {
        type: { summary: 'string' },
        defaultValue: { summary: 'primary' },
      },
    },
    size: {
      control: 'select',
      options: ['sm', 'md', 'lg'],
      description: 'Button size',
      table: {
        type: { summary: 'string' },
        defaultValue: { summary: 'md' },
      },
    },
    disabled: {
      control: 'boolean',
      description: 'Disabled state',
      table: {
        type: { summary: 'boolean' },
        defaultValue: { summary: 'false' },
      },
    },
    children: {
      control: 'text',
      description: 'Button content',
      table: {
        type: { summary: 'ReactNode' },
      },
    },
    onClick: {
      action: 'clicked',
      description: 'Click handler',
      table: {
        type: { summary: 'function' },
      },
    },
  },
} satisfies Meta<typeof Button>;

export default meta;
type Story = StoryObj<typeof meta>;

/**
 * Primary variant button (default).
 * Use for main calls-to-action.
 */
export const Primary: Story = {
  args: {
    variant: 'primary',
    children: 'Click me',
    disabled: false,
  },
};

/**
 * Secondary variant button.
 * Use for alternative or less important actions.
 */
export const Secondary: Story = {
  args: {
    variant: 'secondary',
    children: 'Secondary',
  },
};

/**
 * Danger variant button.
 * Use for destructive actions (delete, remove, etc).
 */
export const Danger: Story = {
  args: {
    variant: 'danger',
    children: 'Delete',
  },
};

/**
 * Disabled state.
 * Button is not interactive.
 */
export const Disabled: Story = {
  args: {
    variant: 'primary',
    children: 'Disabled',
    disabled: true,
  },
};

/**
 * Small size variant.
 * Use in compact layouts or lists.
 */
export const Small: Story = {
  args: {
    size: 'sm',
    children: 'Small',
  },
};

/**
 * Medium size variant (default).
 * Use for standard buttons in forms and pages.
 */
export const Medium: Story = {
  args: {
    size: 'md',
    children: 'Medium',
  },
};

/**
 * Large size variant.
 * Use for hero CTAs or prominent actions.
 */
export const Large: Story = {
  args: {
    size: 'lg',
    children: 'Large',
  },
};

/**
 * With long text content.
 * Shows text wrapping behavior.
 */
export const LongText: Story = {
  args: {
    children: 'This is a button with a long text that might wrap depending on the container width',
  },
};

/**
 * Button with icon (if applicable).
 * Shows composition with icons.
 */
export const WithIcon: Story = {
  args: {
    children: '➜ Continue',
  },
  decorators: [
    (Story) => (
      <div style={{ padding: '20px' }}>
        <Story />
      </div>
    ),
  ],
};

/**
 * Multiple buttons in a group.
 * Shows typical button combinations.
 */
export const ButtonGroup: Story = {
  render: () => (
    <div style={{ display: 'flex', gap: '12px' }}>
      <Button variant="primary">Confirm</Button>
      <Button variant="secondary">Cancel</Button>
    </div>
  ),
};

/**
 * All size variants together.
 * Visual comparison of different sizes.
 */
export const AllSizes: Story = {
  render: () => (
    <div style={{ display: 'flex', gap: '12px', alignItems: 'center' }}>
      <Button size="sm">Small</Button>
      <Button size="md">Medium</Button>
      <Button size="lg">Large</Button>
    </div>
  ),
};

/**
 * All variants together.
 * Visual comparison of different styles.
 */
export const AllVariants: Story = {
  render: () => (
    <div style={{ display: 'flex', gap: '12px' }}>
      <Button variant="primary">Primary</Button>
      <Button variant="secondary">Secondary</Button>
      <Button variant="danger">Danger</Button>
    </div>
  ),
};

/**
 * Interaction test: Click handler fires.
 * Demonstrates event handling in Storybook.
 */
export const WithClick: Story = {
  args: {
    children: 'Click me',
  },
  play: async ({ canvasElement }) => {
    const button = canvasElement.querySelector('button');
    if (button) {
      // Simulate user click
      await button.click();
    }
  },
};

/**
 * Dark mode support.
 * Shows button in dark color scheme.
 */
export const DarkMode: Story = {
  args: {
    variant: 'primary',
    children: 'Dark mode button',
  },
  decorators: [
    (Story) => (
      <div style={{ colorScheme: 'dark', padding: '20px' }}>
        <Story />
      </div>
    ),
  ],
  parameters: {
    backgrounds: { default: 'dark' },
  },
};

/**
 * Mobile viewport.
 * Shows button on small screen.
 */
export const Mobile: Story = {
  args: {
    children: 'Mobile button',
  },
  parameters: {
    viewport: {
      defaultViewport: 'mobile1',
    },
  },
};
```

---

## Story Writing Guidelines

### Structure

1. **Meta object** — Configure component and global settings
2. **Export default meta** — Required for Storybook
3. **Type definition** — `type Story = StoryObj<typeof meta>`
4. **Stories** — Export individual story variations

### Naming Conventions

- **Meta title:** `Components/{{ComponentName}}`
- **Story name:** PascalCase, descriptive (Primary, Secondary, WithIcon, etc.)
- **Export:** Use named exports (not default)

### JSDoc Comments

Every story should have a JSDoc comment:

```tsx
/**
 * {{STORY_NAME}} variant/state.
 * {{WHEN_TO_USE_THIS_STORY}} 
 */
export const StoryName: Story = {
  args: { /* ... */ },
};
```

### Args Pattern

Define story variations via args (props):

```tsx
export const Primary: Story = {
  args: {
    variant: 'primary',
    children: 'Click me',
    disabled: false,
  },
};

export const Disabled: Story = {
  args: {
    variant: 'primary',
    children: 'Disabled',
    disabled: true,  // Only variant from Primary
  },
};
```

### Decorators

Use decorators for layout, styling, context:

```tsx
export const WithPadding: Story = {
  args: { children: 'Padded button' },
  decorators: [
    (Story) => (
      <div style={{ padding: '20px', border: '1px dashed #ccc' }}>
        <Story />
      </div>
    ),
  ],
};
```

### Composition Stories

Use `render()` for complex multi-component stories:

```tsx
export const ButtonGroup: Story = {
  render: () => (
    <div style={{ display: 'flex', gap: '12px' }}>
      <Button variant="primary">Save</Button>
      <Button variant="secondary">Cancel</Button>
    </div>
  ),
};
```

### Interaction Testing

Use Storybook's `play()` function for interaction tests:

```tsx
import { userEvent } from '@storybook/test';

export const WithInteraction: Story = {
  args: { children: 'Click me' },
  play: async ({ canvasElement }) => {
    const button = canvasElement.querySelector('button');
    await userEvent.click(button!);
  },
};
```

### ArgTypes

Document component props with `argTypes`:

```tsx
argTypes: {
  variant: {
    control: 'select',
    options: ['primary', 'secondary', 'danger'],
    description: 'Visual style variant',
  },
  size: {
    control: 'select',
    options: ['sm', 'md', 'lg'],
    description: 'Button size',
  },
  disabled: {
    control: 'boolean',
    description: 'Disabled state prevents interaction',
  },
}
```

---

## Required Stories

Every component should have at minimum:

- [ ] Default variant (primary use case)
- [ ] Alternative variants (if multiple exist)
- [ ] Disabled state (if applicable)
- [ ] Different sizes (if supported)
- [ ] With content variations (short, long, icon)
- [ ] Dark mode (if colors used)

## Optional Stories

Include if applicable:

- [ ] Hover/focus states
- [ ] Error states (for inputs)
- [ ] Loading states
- [ ] Composition with other components
- [ ] Mobile/responsive behavior
- [ ] Accessibility (keyboard navigation)

---

## Testing Stories

Verify stories render and behave correctly:

```bash
# Start Storybook
npm run storybook

# Check each story:
# 1. Visual appearance matches design system
# 2. Variants are distinct
# 3. Dark mode is readable
# 4. Mobile responsive
# 5. Interactions work (if using play())
```

---

## Automation

Generate stories from component props:

```bash
# Tools like Storybook's autodocs reduce manual work
# Ensure JSDoc comments are complete for auto-generation
```

**Autodocs tag:**
Always include `tags: ['autodocs']` to enable automatic prop documentation.

---

## Integration

Stories are:
- **Design reference** — Show component capabilities
- **Developer documentation** — How to use the component
- **QA test suite** — Verify component behavior
- **Design review** — Visual verification pre-PR
