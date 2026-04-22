# AGENTS.md — Backend

## Scope

This document covers backend services, API endpoints, database layer, and business logic. Refer here when implementing features, adding endpoints, or modifying data schemas.

## File Index

### API Layer
| File | Purpose |
|------|---------|
| `internal/api/handlers.go` | TODO: HTTP request handlers |
| `internal/api/middleware.go` | TODO: Auth, logging, error handling |
| `internal/api/routes.go` | TODO: Route registration |

### Business Logic
| File | Purpose |
|------|---------|
| `internal/service/service.go` | TODO: Core business logic |
| `internal/service/validation.go` | TODO: Input validation |
| `internal/service/errors.go` | TODO: Error types and handling |

### Data Layer
| File | Purpose |
|------|---------|
| `internal/store/db.go` | TODO: Database connection pool |
| `internal/store/repo.go` | TODO: Data access methods |
| `internal/store/migrations/` | TODO: SQL schema migrations |

### Configuration & Server
| File | Purpose |
|------|---------|
| `internal/config/config.go` | TODO: Configuration struct and parsing |
| `cmd/main.go` | TODO: Server entrypoint and initialization |

### Observability
| File | Purpose |
|------|---------|
| `internal/observability/metrics.go` | TODO: Prometheus metrics |
| `internal/observability/traces.go` | TODO: OpenTelemetry tracing |

## Key Types

```go
// TODO: Define key domain models
type User struct {
    ID        int64
    Name      string
    CreatedAt time.Time
}

// TODO: API request/response types
type CreateUserRequest struct {
    Name string `json:"name" validate:"required"`
}

type ErrorResponse struct {
    Error   string `json:"error"`
    Code    string `json:"code"`
    Details string `json:"details,omitempty"`
}
```

## Data Flow Diagram

```
Request → Handler → Service → Repository → Database
           ↓
        Middleware (Auth, Logging, Recovery)
           ↓
       Error Handling → Response
```

## Change Patterns

### Adding a New Endpoint
1. Create handler function in `internal/api/handlers.go`:
   ```go
   // GetUser retrieves a user by ID.
   // Complexity: O(1) database lookup
   func (h *Handler) GetUser(w http.ResponseWriter, r *http.Request) { ... }
   ```
2. Register route in `internal/api/routes.go`
3. Add corresponding repo method in `internal/store/repo.go`
4. Document endpoint in API documentation
5. Add unit tests in `*_test.go` file
6. Update CLAUDE.md if this is a new API section

### Adding a Database Migration
1. Create timestamped file: `internal/store/migrations/202604221000_add_users_table.sql`
2. Write UP migration (create/alter schema)
3. Write DOWN migration (rollback, reversible)
4. Test both directions locally
5. Add corresponding repository methods
6. Document schema changes in AGENTS.md

### Adding a Service Method
1. Define method on service struct with clear godoc:
   ```go
   // CreateUser creates a new user and returns its ID.
   // Complexity: O(1) for business logic, O(1) for DB insert
   func (s *Service) CreateUser(ctx context.Context, name string) (int64, error) { ... }
   ```
2. Add input validation
3. Add comprehensive error handling
4. Add unit tests
5. Update this file if scope expands

### Modifying Error Handling
1. Define new error type in `internal/service/errors.go`
2. Update handler to use typed error
3. Update middleware to handle error type
4. Document in error response format
5. Add test cases for new error scenarios

## Database Constraints
- All migrations must be reversible (write DOWN migration)
- Schema changes must not break existing queries
- Add indexes for frequently queried columns
- Document all schema changes in comments

## Observability Requirements
- All handlers must emit metrics (request count, latency, errors)
- Add trace spans for major operations
- Log structured data (JSON format)
- No sensitive data in logs

## Before Committing
- `make test` passes
- `make lint` passes
- New endpoints have tests (target: >80% coverage)
- Migrations are reversible: test UP and DOWN
- File index in this AGENTS.md updated if files added/renamed
