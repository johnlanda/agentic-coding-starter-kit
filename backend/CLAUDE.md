# CLAUDE.md — Backend

## Tech Stack

- **Language:** {{BACKEND_LANGUAGE}} (e.g., Go, Rust, Python)
- **Framework:** TODO: Primary framework/runtime
- **Database:** TODO: Primary database (PostgreSQL, MongoDB, etc.)
- **API Protocol:** TODO: REST, gRPC, or both
- **Package Manager:** TODO: Go modules, pip, Cargo, etc.

## API Conventions

- **Versioning:** TODO: Semantic versioning for APIs
- **Error Handling:** TODO: Error response format and codes
- **Authentication:** TODO: Auth mechanism (JWT, OAuth, mTLS, etc.)
- **Rate Limiting:** TODO: Describe rate limit strategy
- **Observability:** All endpoints must expose OTEL metrics and traces

## Commands

| Command | Purpose |
|---------|---------|
| `make build` | Build backend binary |
| `make test` | Run unit tests |
| `make test-integration` | Run integration tests |
| `make lint` | Run linter |
| `make generate` | Generate code (mocks, clients, etc.) |
| `make gen-check` | Verify generated code is up-to-date |

## Database Migrations

- **Migration Tool:** TODO: Specify tool (migrate, Alembic, etc.)
- **Location:** `internal/store/migrations/`
- **Naming Convention:** `YYYYMMDDHHMMSS_description.sql`
- **Backward Compatibility:** Migrations must be reversible
- **Schema Changes:** Document in AGENTS.md before deployment

## Key Directories

```
backend/
├── cmd/                        # Binary entrypoints
├── internal/
│   ├── api/                    # API handlers/routes
│   ├── store/                  # Database layer
│   │   └── migrations/         # Schema migrations
│   ├── service/                # Business logic
│   └── config/                 # Configuration
├── proto/                      # Protobuf definitions (if applicable)
└── Makefile
```

## Documentation Standards

- **Godoc comments** for all public functions
- **Big O complexity** annotations for hot-path functions
- **Example usage** in docstrings for complex APIs
- **TODO comments** for pending work (link to GitHub issue if applicable)

## Before Committing

1. Run `make test` and ensure all tests pass
2. Run `make lint` and fix any violations
3. Run `make gen-check` if schema changed
4. Update `internal/*/AGENTS.md` file index if files were added/renamed
