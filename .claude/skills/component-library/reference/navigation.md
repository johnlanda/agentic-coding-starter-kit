# Navigation Components & Patterns

## Breadcrumb Navigation

Show the current page location in a hierarchy.

```tsx
<Breadcrumb
  items={[
    { label: "Home", href: "/" },
    { label: "Dashboard", href: "/dashboard" },
    { label: "Settings", href: "/dashboard/settings" },
    { label: "Profile", href: "/dashboard/settings/profile" },
  ]}
/>
```

**Rendered:** Home / Dashboard / Settings / Profile

**Props:**
- `items` (array) — breadcrumb path items
- `separator` (string) — separator character (default: "/")
- `maxItems` (number) — collapse long paths with ellipsis

**Responsive Collapse:**
```tsx
<Breadcrumb
  items={breadcrumbs}
  maxItems={3}  // Show first + last 2 on mobile
/>
```

## Tabs Component

Organize related content into sections.

```tsx
<Tabs
  defaultTab="overview"
  tabs={[
    {
      id: "overview",
      label: "Overview",
      content: <Overview />,
    },
    {
      id: "settings",
      label: "Settings",
      content: <Settings />,
    },
    {
      id: "activity",
      label: "Activity",
      content: <ActivityLog />,
    },
  ]}
/>
```

**Props:**
- `tabs` (array) — tab definitions
- `defaultTab` (string) — active tab on mount
- `onChange` (function) — tab change handler
- `variant` (string) — "default" or "underline"

**Controlled:**
```tsx
const [activeTab, setActiveTab] = useState("overview");

<Tabs
  activeTab={activeTab}
  onChange={setActiveTab}
  tabs={tabs}
/>
```

## Sidebar Navigation

Vertical navigation menu for main sections.

```tsx
<div className="flex">
  <aside className="w-64 bg-surface border-r p-lg">
    <nav className="space-y-sm">
      {navItems.map(item => (
        <NavLink
          key={item.id}
          href={item.href}
          icon={item.icon}
          active={location.pathname === item.href}
        >
          {item.label}
        </NavLink>
      ))}
    </nav>
  </aside>
  <main className="flex-1">
    {/* Page content */}
  </main>
</div>
```

**Collapsible Sidebar:**
```tsx
const [sidebarOpen, setSidebarOpen] = useState(true);

<aside className={`${sidebarOpen ? "w-64" : "w-20"} transition-all`}>
  {/* Items with icons only when collapsed */}
</aside>
```

## NavLink Component

Individual navigation link with active state.

```tsx
<NavLink
  href="/dashboard"
  icon={<Dashboard size={20} />}
  active={isActive}
  onClick={handleNavigate}
>
  Dashboard
</NavLink>
```

**Props:**
- `href` (string) — link target
- `icon` (React element) — optional icon
- `active` (boolean) — highlight active link
- `badge` (string) — notification badge (e.g., unread count)

**With Badge:**
```tsx
<NavLink href="/messages" icon={<Mail size={20} />} badge="3">
  Messages
</NavLink>
```

## Dropdown Menu

Context-specific actions menu.

```tsx
<Menu
  trigger={<Button variant="icon">⋮</Button>}
  items={[
    { label: "Edit", onClick: handleEdit },
    { label: "Duplicate", onClick: handleDuplicate },
    { label: "Delete", onClick: handleDelete, variant: "error" },
  ]}
/>
```

**Positioning:**
```tsx
<Menu
  trigger={button}
  items={items}
  align="right"  // "left" | "right"
  placement="bottom"  // "top" | "bottom"
/>
```

## Pagination Navigation

Move between pages of data.

```tsx
<Pagination
  current={page}
  total={totalPages}
  onChange={setPage}
  siblingsCount={2}  // Show 2 pages on each side
/>
```

**Rendered:** < 1 2 3 4 5 > (shows ellipsis if needed)

**Props:**
- `current` (number) — current page
- `total` (number) — total pages
- `onChange` (function) — page change handler
- `disabled` (boolean)
- `size` (string) — "sm" | "md" | "lg"

## Mobile Navigation

**Hamburger Menu (Mobile):**
```tsx
const [mobileMenuOpen, setMobileMenuOpen] = useState(false);

<>
  <button onClick={() => setMobileMenuOpen(!mobileMenuOpen)}>
    {mobileMenuOpen ? <X /> : <Menu />}
  </button>
  
  {mobileMenuOpen && (
    <div className="fixed inset-0 bg-surface z-50 p-lg space-y-md">
      {navItems.map(item => (
        <NavLink
          key={item.id}
          href={item.href}
          onClick={() => setMobileMenuOpen(false)}
        >
          {item.label}
        </NavLink>
      ))}
    </div>
  )}
</>
```

**Responsive Navigation:**
```tsx
// Hide sidebar on mobile, show hamburger instead
<div className="hidden lg:block w-64">
  {/* Desktop sidebar */}
</div>

<div className="lg:hidden">
  {/* Mobile hamburger */}
</div>
```

## Best Practices

- **Consistency:** Use same navigation pattern across all pages
- **Clarity:** Label links descriptively, use icons as visual aids only
- **Accessibility:** Include ARIA labels, keyboard navigation support
- **Performance:** Lazy-load non-critical menu items
- **Mobile-First:** Design for mobile first, enhance for desktop
