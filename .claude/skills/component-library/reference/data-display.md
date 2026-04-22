# Data Display Components & Patterns

## DataTable Component

Display structured tabular data with sorting, filtering, and pagination.

```tsx
<DataTable
  columns={[
    { key: "name", label: "Name", sortable: true },
    { key: "email", label: "Email" },
    { key: "status", label: "Status", render: (value) => <Badge>{value}</Badge> },
  ]}
  data={users}
  onRowClick={(row) => navigate(`/user/${row.id}`)}
  pagination={{ page, pageSize, total }}
  onPageChange={setPage}
/>
```

**Props:**
- `columns` (array) — column definitions
- `data` (array) — row data
- `sortable` (boolean) — enable sorting
- `onSort` (function) — sort handler
- `pagination` (object) — pagination config
- `onRowClick` (function) — row click handler
- `selectable` (boolean) — enable row selection
- `onSelectionChange` (function) — selection handler
- `loading` (boolean) — show skeleton loader

## Card Grid

Group related content with the Card component.

```tsx
<div className="grid grid-cols-3 gap-lg">
  {items.map(item => (
    <Card key={item.id} className="hover:shadow-standard cursor-pointer">
      <h3 className="font-bold mb-md">{item.title}</h3>
      <p className="text-secondary text-sm mb-lg">{item.description}</p>
      <Badge variant="success">{item.status}</Badge>
    </Card>
  ))}
</div>
```

**Responsive:**
```tsx
<div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-lg">
  {/* Grid collapses on mobile */}
</div>
```

## List Patterns

**Simple List:**
```tsx
<div className="space-y-md">
  {items.map(item => (
    <div key={item.id} className="flex items-center justify-between p-md border-b">
      <span>{item.name}</span>
      <Badge>{item.status}</Badge>
    </div>
  ))}
</div>
```

**List with Avatar:**
```tsx
<div className="space-y-md">
  {users.map(user => (
    <div key={user.id} className="flex items-center gap-md p-md">
      <Avatar src={user.avatar} alt={user.name} />
      <div>
        <p className="font-bold">{user.name}</p>
        <p className="text-secondary text-sm">{user.email}</p>
      </div>
    </div>
  ))}
</div>
```

## Badge Patterns

**Status Badges:**
```tsx
<Badge variant="success">Active</Badge>
<Badge variant="warning">Pending</Badge>
<Badge variant="error">Failed</Badge>
```

**Category Badges:**
```tsx
{item.tags.map(tag => (
  <Badge key={tag} variant="secondary">
    {tag}
  </Badge>
))}
```

**Dismissible Badge:**
```tsx
<Badge
  onDismiss={() => removeTag(tag)}
  icon={<X size={14} />}
>
  {tag}
</Badge>
```

## Pagination

**Manual:**
```tsx
<div className="flex justify-between items-center mt-lg">
  <Button onClick={() => setPage(p => p - 1)} disabled={page === 1}>
    Previous
  </Button>
  <span>Page {page} of {totalPages}</span>
  <Button onClick={() => setPage(p => p + 1)} disabled={page === totalPages}>
    Next
  </Button>
</div>
```

**With DataTable:**
```tsx
<DataTable
  data={data}
  columns={columns}
  pagination={{ page, pageSize: 10, total }}
  onPageChange={setPage}
/>
```

## Empty State

**No Data Message:**
```tsx
<EmptyState
  icon={<Database size={48} />}
  title="No data yet"
  description="Start by creating your first item"
  action={<Button onClick={handleCreate}>Create</Button>}
/>
```

**Loading State:**
```tsx
{loading ? (
  <div className="space-y-md">
    {Array(3).fill(0).map((_, i) => (
      <Card key={i} className="h-20 bg-skeleton animate-pulse" />
    ))}
  </div>
) : (
  <DataTable data={data} columns={columns} />
)}
```

## Filtering & Search

**Search Input:**
```tsx
<Input
  name="search"
  placeholder="Search..."
  value={searchTerm}
  onChange={(e) => setSearchTerm(e.target.value)}
/>
```

**Filter Panel:**
```tsx
<div className="p-lg border-b space-y-md">
  <Select
    name="status"
    label="Status"
    options={statuses}
    onChange={(val) => setFilters({...filters, status: val})}
  />
  <Select
    name="category"
    label="Category"
    options={categories}
  />
  <Button onClick={handleReset} variant="secondary">Reset</Button>
</div>
```

## Responsive Table (Mobile-Friendly)

**Stacked Cards on Mobile:**
```tsx
// Use Card grid on mobile, DataTable on desktop
{isMobile ? (
  <div className="space-y-md">
    {data.map(row => (
      <Card key={row.id}>
        {Object.entries(row).map(([key, value]) => (
          <div key={key} className="flex justify-between mb-sm">
            <span className="font-bold">{columnLabel(key)}:</span>
            <span>{value}</span>
          </div>
        ))}
      </Card>
    ))}
  </div>
) : (
  <DataTable data={data} columns={columns} />
)}
```
