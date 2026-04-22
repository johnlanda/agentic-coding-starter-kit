---
name: database
description: "Schema changes, migrations, and query patterns for {{DATABASE_TYPE}}"
---

# Database Skill

Safe and structured approach to database changes, migrations, and query optimization.

## Migration Rules

**Golden Rules:**
1. Always create a migration file (never modify existing migrations)
2. Every migration has an `up` and `down` (rollback)
3. Test migrations with `--dry-run` before applying
4. Update API layer after schema changes
5. Update AGENTS.md when adding new tables or major column changes

**Never:**
- Modify migrations after they've been applied
- Apply schema changes without migration files
- Forget the down/rollback
- Mix multiple unrelated changes in one migration

## Naming Conventions

**Migration Filename Format:**
```
{{TIMESTAMP}}_{{DESCRIPTIVE_NAME}}.sql
```

**Examples:**
- `20260422120000_create_users_table.sql`
- `20260422130500_add_email_index_to_users.sql`
- `20260422140000_rename_user_status_column.sql`

**Timestamp:** `YYYYMMDDHHmmss` (ISO 8601, UTC)

**Naming Guidelines:**
- Start with action: `create_`, `add_`, `drop_`, `rename_`, `modify_`
- Be specific: `users_table` not `schema`
- Include object type: `index`, `column`, `constraint`

## Schema Change Workflow

### 1. Create Migration File

```sql
-- migrations/20260422120000_create_users_table.sql

-- up
CREATE TABLE users (
  id BIGSERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_users_email ON users(email);

-- down
DROP TABLE IF EXISTS users;
```

### 2. Dry Run (Test)

```bash
# Test the migration without applying
./scripts/migrate.sh --target={{MIGRATION_NAME}} --dry-run

# Verify output: schema changes, no errors
```

### 3. Update AGENTS.md

Add to `database/AGENTS.md` or `api/AGENTS.md`:

```markdown
### Schema Changes
- **20260422120000_create_users_table.sql**
  - Creates `users` table with id, username, email, password_hash
  - Adds unique index on email for login lookup
  - Related API: UserService (api/user.go)
```

### 4. Update API Layer

If adding columns or tables:

```go
// api/user.go

type User struct {
  ID        int64     `db:"id"`
  Username  string    `db:"username"`
  Email     string    `db:"email"`
  CreatedAt time.Time `db:"created_at"`
  UpdatedAt time.Time `db:"updated_at"`
}

// Add database query
func GetUserByEmail(ctx context.Context, email string) (*User, error) {
  // SELECT * FROM users WHERE email = $1
}
```

## Query Patterns

See `reference/queries.md` for:
- Parameterized queries (prevent SQL injection)
- Efficient joins (avoid N+1)
- Pagination and sorting
- Transaction handling
- Index usage

## Progressive Disclosure

**This skill** — Overview, migration workflow, key rules
**`reference/migrations.md`** — Migration file template and patterns
**`reference/queries.md`** — Query optimization, N+1 prevention, indexing

## Best Practices

**Column Defaults:**
```sql
-- Good: explicit defaults
created_at TIMESTAMP DEFAULT NOW(),
is_active BOOLEAN DEFAULT true,

-- Avoid: logic in DB that changes
status VARCHAR DEFAULT 'pending'  -- Status should come from app logic
```

**Indexing:**
```sql
-- Hot path queries need indexes
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_posts_user_id ON posts(user_id);

-- Avoid over-indexing; measure with EXPLAIN ANALYZE
```

**Foreign Keys:**
```sql
CREATE TABLE posts (
  id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  -- Cascade deletes orphaned posts when user deleted
);
```

**Constraints:**
```sql
-- Use constraints to enforce data integrity
ALTER TABLE users ADD CONSTRAINT username_not_empty CHECK (length(username) > 0);
```

## Testing Migrations

```bash
# Test locally first
docker-compose up db

# Apply migrations
./scripts/migrate.sh

# Verify schema
\d users  -- PostgreSQL describe table

# Rollback if needed
./scripts/migrate.sh --rollback

# Re-apply to verify round-trip
./scripts/migrate.sh
```

## Rollback Pattern

Every migration has reversible down steps:

```sql
-- up
CREATE TABLE events (id BIGSERIAL PRIMARY KEY, ...);
CREATE INDEX idx_events_user_id ON events(user_id);

-- down
DROP INDEX IF EXISTS idx_events_user_id;
DROP TABLE IF EXISTS events;
```

**Apply with confidence:** If migration fails, rollback is automatic.

## When to Create a New Skill

- Adding a new database (switch DB type)
- Major schema redesign (sharding, replication)
- Complex migration strategies (zero-downtime, shadow tables)

## References

- **Migrations template:** `reference/migrations.md`
- **Query patterns:** `reference/queries.md`
- **Hot-path query performance:** Include Big O in godoc comments
- **AGENTS.md:** Document schema changes and related code
