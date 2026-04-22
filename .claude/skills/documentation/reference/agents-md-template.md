# AGENTS.md Template

Template for creating comprehensive AGENTS.md documentation. Use this for module-level documentation.

---

# {{MODULE_NAME}}

**Location:** `{{PATH}}/`  
**Language:** {{LANGUAGE}}  
**Related Skills:** {{SKILL_NAMES}}  
**Last Reviewed:** {{DATE}}

---

## Overview

{{ONE_PARAGRAPH_SUMMARY}}

**Responsibilities:**
- {{KEY_RESPONSIBILITY_1}}
- {{KEY_RESPONSIBILITY_2}}
- {{KEY_RESPONSIBILITY_3}}

---

## File Index

| File | Purpose | Key Exports |
|------|---------|-------------|
| `main.go` | Primary module logic | {{EXPORTED_NAMES}} |
| `types.go` | Type definitions | {{STRUCT_NAMES}} |
| `service.go` | Business logic | {{FUNCTION_NAMES}} |
| `store.go` | Database queries | {{QUERY_FUNCTIONS}} |

**Module Imports:**
```go
import (
  "github.com/user/project/api"         // API types
  "github.com/user/project/store"       // Database layer
)
```

---

## API

**Public Functions:**

```go
// Service represents the user service.
type Service struct {
  store UserStore
}

// NewService creates a new user service.
// Complexity: O(1)
func NewService(store UserStore) *Service

// CreateUser creates a new user account.
// Complexity: O(1) insert + O(1) email index
// Returns error if email already exists (UNIQUE constraint)
func (s *Service) CreateUser(ctx context.Context, req CreateUserRequest) (*User, error)

// GetUserByID retrieves a user by primary key.
// Complexity: O(1) indexed lookup
func (s *Service) GetUserByID(ctx context.Context, id int64) (*User, error)

// ListUsers fetches users with pagination.
// Complexity: O(n log n) where n <= page_size
// Pagination required for large datasets; see reference/queries.md
func (s *Service) ListUsers(ctx context.Context, page, limit int) ([]*User, error)
```

**Request/Response Types:**

```go
// CreateUserRequest represents user creation input.
type CreateUserRequest struct {
  Name     string `json:"name" validate:"required,min=1,max=255"`
  Email    string `json:"email" validate:"required,email"`
  Password string `json:"password" validate:"required,min=8"`
}

// User represents a user in the system.
type User struct {
  ID        int64     `db:"id"`
  Name      string    `db:"name"`
  Email     string    `db:"email"`
  CreatedAt time.Time `db:"created_at"`
  UpdatedAt time.Time `db:"updated_at"`
}
```

---

## Configuration

**Environment Variables:**
- `DB_HOST` — Database hostname (default: localhost)
- `DB_PORT` — Database port (default: 5432)
- `LOG_LEVEL` — Logging level: debug, info, warn, error (default: info)

**Settings:**
```go
Config{
  MaxLoginAttempts: 5,           // Rate limiting
  PasswordMinLength: 8,          // Validation
  SessionDuration: 24 * time.Hour, // Auth session
}
```

---

## Database Schema

**Tables:**

| Table | Purpose | Key Columns |
|-------|---------|------------|
| `users` | User accounts | id (pk), email (unique), password_hash, created_at |
| `user_sessions` | Active sessions | id (pk), user_id (fk), token (unique), expires_at |

**Schema:**

```sql
CREATE TABLE users (
  id BIGSERIAL PRIMARY KEY,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_users_email ON users(email);

CREATE TABLE user_sessions (
  id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  token VARCHAR(255) NOT NULL UNIQUE,
  expires_at TIMESTAMP NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_user_sessions_user_id ON user_sessions(user_id);
CREATE INDEX idx_user_sessions_token ON user_sessions(token);
```

**Related Migrations:**
- `20260422120000_create_users_table.sql` — Initial users table
- `20260422120100_create_user_sessions_table.sql` — Session management

---

## API Endpoints

**Authentication Endpoints:**

| Method | Path | Purpose | Auth |
|--------|------|---------|------|
| POST | `/api/v1/auth/register` | Create user account | None |
| POST | `/api/v1/auth/login` | Create session, return token | Basic (email/password) |
| POST | `/api/v1/auth/logout` | Invalidate session | Bearer token |

**User Endpoints:**

| Method | Path | Purpose | Auth |
|--------|------|---------|------|
| GET | `/api/v1/users/:id` | Get user details | Bearer |
| PUT | `/api/v1/users/:id` | Update user profile | Bearer |
| DELETE | `/api/v1/users/:id` | Delete user account | Bearer |

**Example Request/Response:**

```bash
curl -X POST http://localhost:8080/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com","password":"secure123"}'

# Response (201):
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

---

## Workflow

**User Registration Flow:**

```
POST /auth/register
  ↓
Validate input (email format, password strength)
  ↓
Hash password (bcrypt)
  ↓
Insert into users table
  ↓
Create welcome email
  ↓
Return user (201 Created)
```

**User Login Flow:**

```
POST /auth/login
  ↓
Lookup user by email
  ↓
Verify password hash
  ↓
Create session (token + expiration)
  ↓
Return Bearer token
  ↓
Client uses token in Authorization header
```

---

## Testing

**Unit Tests:**
- `TestCreateUser_Valid` — Happy path
- `TestCreateUser_DuplicateEmail` — Unique constraint
- `TestCreateUser_InvalidEmail` — Validation error
- `TestGetUserByID_Found` — Successful lookup
- `TestGetUserByID_NotFound` — 404 handling

**Run tests:**
```bash
go test ./... -v
go test ./... -cover  # Coverage report
```

**Integration Tests:**
- Full signup → login → logout flow
- Database transaction rollback on error
- Email sending (mock)

---

## Security Considerations

**Password Handling:**
- Hash passwords with bcrypt (cost 12+)
- Never log passwords
- Require minimum 8 characters
- Consider enforcing complexity (e.g., uppercase, numbers, symbols)

**Session Management:**
- Tokens stored in database (not JWT) for invalidation
- Token expires after 24 hours of inactivity
- Logout invalidates token immediately
- Rate limit login attempts (5 tries, then 15-min lockout)

**SQL Injection Prevention:**
- Use parameterized queries (all DB calls use $1, $2, etc.)
- Never string-concatenate user input
- See reference/queries.md for patterns

---

## Known Limitations

1. **No email verification** — New users can use any email
   - Mitigation: Email verification flow (separate feature)
   - Ticket: #115

2. **No password reset** — Locked accounts require admin intervention
   - Mitigation: Forgot password flow with email token
   - Ticket: #116

3. **No social login** — Email/password only
   - Mitigation: OAuth integration (Google, GitHub)
   - Ticket: #117

4. **Brute force on email lookup** — User enumeration possible
   - Mitigation: Generic error messages, CAPTCHA on repeated failures
   - Ticket: #118

---

## Future Work

- [ ] Email verification on signup
- [ ] Password reset flow with email tokens
- [ ] OAuth/SSO integration (Google, GitHub)
- [ ] Two-factor authentication (2FA)
- [ ] Account lockout after failed attempts
- [ ] Audit log for security events

---

## Performance Notes

**Hot Paths:**
- `GetUserByID()` — Called on every request (must be O(1))
  - Ensure PK index exists
  - Consider caching (Redis) for frequently accessed users

**Optimization Opportunities:**
- Cache user profiles in Redis (invalidate on update)
- Batch email sending for bulk operations
- Archive old sessions (cleanup job)

---

## Related Modules

- **API Layer** (`api/`) — HTTP handlers, request validation
- **Store Layer** (`store/`) — Database queries, transactions
- **Auth Middleware** (`middleware/auth.go`) — Token validation, authorization
- **Email Service** (`service/email/`) — User notifications

---

## References

- **Skills:** `/api-design`, `/database`, `/documentation`
- **Related Issues:** #102, #103, #104
- **Design Doc:** PRD: User Authentication
- **API Spec:** docs/api/auth.md

---

## Reviewers & History

| Date | Reviewer | Changes |
|------|----------|---------|
| 2026-04-22 | {{NAME}} | Initial documentation |
| {{DATE}} | {{NAME}} | {{CHANGES}} |
