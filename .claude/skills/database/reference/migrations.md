# Migration File Templates & Patterns

## Basic Migration Template

```sql
-- migrations/20260422120000_describe_change_here.sql

-- up (forward migration)
-- Add your CREATE, ALTER, or DROP statements here

-- down (rollback migration)
-- Reverse the up statements in reverse order
```

## Create Table Example

```sql
-- migrations/20260422120000_create_users_table.sql

-- up
CREATE TABLE users (
  id BIGSERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL,
  password_hash TEXT NOT NULL,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Add indexes for common queries
CREATE UNIQUE INDEX idx_users_email ON users(email);
CREATE UNIQUE INDEX idx_users_username ON users(username);

-- down
DROP INDEX IF EXISTS idx_users_username;
DROP INDEX IF EXISTS idx_users_email;
DROP TABLE IF EXISTS users;
```

## Add Column Example

```sql
-- migrations/20260422120100_add_phone_to_users.sql

-- up
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);

-- down
ALTER TABLE users DROP COLUMN phone_number;
```

## Add Foreign Key Example

```sql
-- migrations/20260422120200_create_posts_table.sql

-- up
CREATE TABLE posts (
  id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL,
  title VARCHAR(255) NOT NULL,
  content TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  
  CONSTRAINT fk_posts_user_id 
    FOREIGN KEY (user_id) 
    REFERENCES users(id) 
    ON DELETE CASCADE
);

CREATE INDEX idx_posts_user_id ON posts(user_id);

-- down
DROP INDEX IF EXISTS idx_posts_user_id;
DROP TABLE IF EXISTS posts;
```

## Add Index Example

```sql
-- migrations/20260422120300_add_created_at_index_to_posts.sql

-- up
CREATE INDEX idx_posts_created_at ON posts(created_at DESC);

-- down
DROP INDEX IF EXISTS idx_posts_created_at;
```

## Rename Column Example

```sql
-- migrations/20260422120400_rename_user_updated_at_to_modified_at.sql

-- up
ALTER TABLE users RENAME COLUMN updated_at TO modified_at;

-- down
ALTER TABLE users RENAME COLUMN modified_at TO updated_at;
```

## Add Constraint Example

```sql
-- migrations/20260422120500_add_email_constraint_to_users.sql

-- up
ALTER TABLE users 
  ADD CONSTRAINT email_not_empty 
  CHECK (length(email) > 0);

-- down
ALTER TABLE users DROP CONSTRAINT email_not_empty;
```

## Backfill Data Example

```sql
-- migrations/20260422120600_backfill_user_status.sql

-- up
ALTER TABLE users ADD COLUMN status VARCHAR(50) DEFAULT 'active';

-- Backfill existing records
UPDATE users SET status = 'active' WHERE is_active = true;
UPDATE users SET status = 'inactive' WHERE is_active = false;

-- down
ALTER TABLE users DROP COLUMN status;
```

## Best Practices

**Always Reversible:**
- up and down should be exact opposites
- Test rollback locally before deploying
- Don't use dynamic data in up/down

**Safe Alterations:**
```sql
-- Good: ADD is safe, defaults are specified
ALTER TABLE users ADD COLUMN created_at TIMESTAMP DEFAULT NOW();

-- Risky: ALTER TYPE requires careful planning
ALTER TABLE users ALTER COLUMN status TYPE VARCHAR(100);  -- Requires scan
```

**Index Strategy:**
```sql
-- Create indexes after table creation for performance
CREATE INDEX idx_column ON table(column);

-- Drop indexes before dropping columns/tables
DROP INDEX idx_column;
DROP TABLE table;
```

**Foreign Key Safety:**
```sql
-- Use CASCADE for dependent tables
CONSTRAINT fk_name FOREIGN KEY (col) REFERENCES other_table(id) ON DELETE CASCADE;

-- Use RESTRICT for must-exist relationships
CONSTRAINT fk_name FOREIGN KEY (col) REFERENCES other_table(id) ON DELETE RESTRICT;
```

## Common Pitfalls

**Don't:**
- Modify old migrations (always create new ones)
- Leave tables without timestamps
- Forget down/rollback steps
- Mix schema and data migrations
- Change column types without planning

**Do:**
- Always include timestamps (created_at, updated_at)
- Use explicit defaults
- Test migrations locally first
- Document related code changes in AGENTS.md
- Use meaningful names
