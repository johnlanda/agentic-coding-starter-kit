---
name: api-design
description: "RESTful API design, contract validation, versioning, and error handling"
---

# API Design Skill

Establish clear, consistent API contracts that are maintainable and developer-friendly.

## Endpoint Naming Conventions

**RESTful Resources:**

| Operation | Method | Endpoint | Purpose |
|-----------|--------|----------|---------|
| List | GET | `/api/v1/users` | Retrieve all/paginated users |
| Get | GET | `/api/v1/users/:id` | Fetch single user by ID |
| Create | POST | `/api/v1/users` | Create new user |
| Update | PUT | `/api/v1/users/:id` | Replace entire user |
| Partial | PATCH | `/api/v1/users/:id` | Partial update (specific fields) |
| Delete | DELETE | `/api/v1/users/:id` | Delete user |

**Nested Resources:**
```
GET    /api/v1/users/:userId/posts
POST   /api/v1/users/:userId/posts
GET    /api/v1/users/:userId/posts/:postId
DELETE /api/v1/users/:userId/posts/:postId
```

**Query Parameters for Operations:**
```
GET /api/v1/users?page=1&limit=20&sort=-created_at&status=active
```

## Request/Response Patterns

**Standard Request Envelope:**
```json
{
  "name": "John Doe",
  "email": "john@example.com"
}
```

**Standard Response Envelope:**
```json
{
  "success": true,
  "status": 200,
  "data": {
    "id": 123,
    "name": "John Doe",
    "email": "john@example.com",
    "created_at": "2026-04-22T10:00:00Z"
  },
  "timestamp": "2026-04-22T10:00:01Z"
}
```

**Error Response:**
```json
{
  "success": false,
  "status": 400,
  "error": {
    "code": "INVALID_EMAIL",
    "message": "Email address format is invalid",
    "details": {
      "field": "email",
      "value": "not-an-email"
    }
  },
  "timestamp": "2026-04-22T10:00:01Z"
}
```

**Paginated Response:**
```json
{
  "success": true,
  "data": [
    { "id": 1, "name": "User 1" },
    { "id": 2, "name": "User 2" }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 42,
    "pages": 3
  }
}
```

## Standard Status Codes

| Code | Meaning | When to Use |
|------|---------|------------|
| 200 | OK | Successful GET/PUT/PATCH |
| 201 | Created | Resource created (POST) |
| 202 | Accepted | Async operation started |
| 204 | No Content | Success with no body (DELETE) |
| 400 | Bad Request | Invalid input, malformed request |
| 401 | Unauthorized | Missing/invalid authentication |
| 403 | Forbidden | Authenticated but no permission |
| 404 | Not Found | Resource doesn't exist |
| 409 | Conflict | Duplicate (unique constraint), state conflict |
| 422 | Unprocessable | Valid syntax but semantic error |
| 429 | Too Many Requests | Rate limit exceeded |
| 500 | Internal Server Error | Unhandled server error |

## Versioning Strategy

**URL Path Versioning (Recommended):**
```
GET /api/v1/users
GET /api/v2/users  (breaking changes)
```

**Benefits:** Clear, cacheable, version in URL

**API Lifecycle:**
1. Release v1: `/api/v1/...`
2. Add non-breaking features: Still v1
3. Breaking change needed: Release v2
4. Deprecate v1: Support for 6 months, then sunset
5. Announce via: Release notes, documentation, email to API consumers

## Contract Validation

**OpenAPI/Swagger Spec Required:**
```yaml
openapi: 3.0.0
info:
  title: User API
  version: 1.0.0

paths:
  /api/v1/users:
    get:
      summary: List users
      parameters:
        - name: page
          in: query
          type: integer
      responses:
        200:
          description: Success
          schema:
            $ref: '#/components/schemas/UserList'
```

**Implementation Must Match Spec:**
- Use code generation (OpenAPI Generator, Swagger Codegen) OR
- Validate requests against spec at runtime OR
- Document deviations in AGENTS.md

**Breaking Changes:**
- Removing a field
- Changing field type
- Changing HTTP method
- Removing an endpoint
- Making optional field required

**Non-Breaking Changes:**
- Adding optional field
- Adding new endpoint
- Changing error message text
- Adding new query parameter

## Error Format

**Consistent Error Responses:**

```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "One or more fields are invalid",
    "errors": [
      {
        "field": "email",
        "code": "INVALID_FORMAT",
        "message": "Email must be a valid email address"
      },
      {
        "field": "age",
        "code": "OUT_OF_RANGE",
        "message": "Age must be between 0 and 150"
      }
    ]
  }
}
```

**Error Codes:**
- `VALIDATION_ERROR` — Input validation failed
- `AUTHENTICATION_REQUIRED` — Missing auth
- `UNAUTHORIZED` — Invalid auth
- `FORBIDDEN` — No permission
- `NOT_FOUND` — Resource missing
- `CONFLICT` — Duplicate/state conflict
- `INTERNAL_ERROR` — Unhandled server error
- `RATE_LIMITED` — Too many requests

## Request Validation

**Always validate:**
- Required fields present
- Field types correct
- Field lengths within bounds
- Email/URL formats valid
- Enum values allowed
- Numeric ranges valid

```go
// Example validation
type CreateUserRequest struct {
  Name  string `json:"name" validate:"required,min=1,max=255"`
  Email string `json:"email" validate:"required,email"`
  Age   int    `json:"age" validate:"required,min=0,max=150"`
}

validator := validator.New()
err := validator.Struct(req)
if err != nil {
  // Return validation errors
}
```

## Pagination

**Standard Query Parameters:**
- `page` (integer, default 1) — page number
- `limit` (integer, default 20, max 100) — items per page
- `sort` (string, default "-created_at") — sort field, prefix `-` for desc

**Response Includes:**
```json
{
  "data": [...],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 1000,
    "pages": 50,
    "hasNextPage": true,
    "hasPrevPage": false
  }
}
```

## Authentication

**Header Format:**
```
Authorization: Bearer {{TOKEN}}
```

**No Credentials in URL:**
- ✓ `POST /api/v1/users` with header `Authorization: Bearer token`
- ✗ `POST /api/v1/users?api_key=secret`

**Tokens Never in Logs:**
- Scrub/mask tokens in logging
- Don't log Authorization header
- Use structured logging with sensitive field exclusion

## Documentation Example

**Endpoint Documentation Template:**

```markdown
### Create User

**Endpoint:** `POST /api/v1/users`

**Authentication:** Required (Bearer token)

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "age": 30
}
```

**Response (201 Created):**
```json
{
  "success": true,
  "data": {
    "id": 123,
    "name": "John Doe",
    "email": "john@example.com",
    "created_at": "2026-04-22T10:00:00Z"
  }
}
```

**Errors:**
- `400` — Validation error (see error response format)
- `401` — Missing authentication
- `409` — Email already exists
```

## Deprecation Policy

1. **Announce:** Release notes, email, documentation
2. **Support:** Maintain endpoint for 6 months
3. **Redirect (Optional):** Return 301 Moved Permanently to new endpoint
4. **Sunset:** Remove endpoint after support window

```
Deprecation-Warning: This endpoint is deprecated as of 2026-04-22, will be removed 2026-10-22
Sunset: Sun, 22 Oct 2026 00:00:00 GMT
```

## Integration Notes

- **Sync with frontend:** Share endpoint documentation with frontend team
- **Generate SDKs:** Use OpenAPI spec to generate client libraries
- **Update AGENTS.md:** Document API changes and deprecations
- **Test compliance:** Unit tests verify request/response contract
