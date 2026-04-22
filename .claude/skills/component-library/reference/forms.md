# Form Components & Patterns

## Form Structure

Use the `Form` wrapper for consistent spacing and submission handling.

```tsx
<Form onSubmit={handleSubmit}>
  <Input
    name="email"
    label="Email"
    type="email"
    required
    error={errors.email}
  />
  
  <Select
    name="role"
    label="Role"
    options={[
      { value: "admin", label: "Admin" },
      { value: "user", label: "User" },
    ]}
    required
  />
  
  <textarea
    name="bio"
    placeholder="Tell us about yourself"
  />
  
  <Button type="submit">Save</Button>
</Form>
```

## Input Component

**Props:**
- `name` (string) — form field name
- `label` (string) — visible label
- `type` (string) — input type (text, email, password, number, etc.)
- `required` (boolean) — required field indicator
- `disabled` (boolean) — disabled state
- `error` (string) — error message display
- `placeholder` (string) — placeholder text
- `value` (string) — controlled value
- `onChange` (function) — change handler

**Example:**
```tsx
<Input
  name="username"
  label="Username"
  placeholder="john_doe"
  error={errors.username}
  required
/>
```

## Select Component

**Props:**
- `name` (string) — field name
- `label` (string) — label
- `options` (array) — `{ value, label }` items
- `multiple` (boolean) — allow multiple selection
- `disabled` (boolean)
- `error` (string) — error message

**Example:**
```tsx
<Select
  name="category"
  label="Category"
  options={categories}
  error={errors.category}
/>
```

## Validation

**On Change:**
```tsx
const [errors, setErrors] = useState({});

const validate = (name, value) => {
  if (name === "email" && !value.includes("@")) {
    setErrors(prev => ({ ...prev, email: "Invalid email" }));
    return false;
  }
  return true;
};
```

**On Submit:**
```tsx
const handleSubmit = (e) => {
  e.preventDefault();
  const isValid = validateForm(formData);
  if (!isValid) return;
  // Submit
};
```

## Layout Patterns

**Single Column:**
```tsx
<Form className="max-w-md mx-auto">
  {/* Inputs stack vertically */}
</Form>
```

**Two Column:**
```tsx
<Form>
  <div className="grid grid-cols-2 gap-lg">
    <Input name="firstName" label="First Name" />
    <Input name="lastName" label="Last Name" />
  </div>
</Form>
```

**Fieldset Groups:**
```tsx
<fieldset className="mb-xl">
  <legend className="font-bold mb-md">Contact Info</legend>
  <Input name="email" label="Email" />
  <Input name="phone" label="Phone" />
</fieldset>
```

## Form States

**Loading:**
```tsx
<Button type="submit" disabled={isSubmitting}>
  {isSubmitting ? "Saving..." : "Save"}
</Button>
```

**Success:**
```tsx
{submitSuccess && (
  <Alert variant="success">Changes saved successfully</Alert>
)}
```

**Error:**
```tsx
{errors.form && (
  <Alert variant="error">{errors.form}</Alert>
)}
```

## Accessibility

- Label each input (visible or ARIA)
- Mark required fields with `required` prop
- Show error messages near inputs
- Use semantic HTML (`<form>`, `<fieldset>`, `<legend>`)
- Provide keyboard navigation (Tab, Enter to submit)
