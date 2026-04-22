# Query Patterns & Optimization

## Parameterized Queries

**Always use parameters to prevent SQL injection.**

```go
// SAFE: parameterized query
var user User
err := db.QueryRow(
  "SELECT id, email FROM users WHERE email = $1",
  email,  // Parameter substituted safely
).Scan(&user.ID, &user.Email)

// UNSAFE: string concatenation
query := fmt.Sprintf(
  "SELECT id, email FROM users WHERE email = '%s'",
  email,  // SQL injection vulnerability!
)
```

## N+1 Query Prevention

**Problem:** Loading a list, then querying for each item.

```go
// BAD: N+1 queries (1 list + N detail queries)
posts, _ := db.Query("SELECT id FROM posts")
for _, post := range posts {
  comments, _ := db.Query(
    "SELECT * FROM comments WHERE post_id = $1",
    post.ID,  // 1 query per post
  )
}

// GOOD: Join in one query
rows, _ := db.Query(`
  SELECT p.id, p.title, c.id, c.content
  FROM posts p
  LEFT JOIN comments c ON c.post_id = p.id
  ORDER BY p.id
`)
// Then group results in application code
```

**Pattern: Load related data together**

```go
// Fetch posts with comment counts in one query
type PostWithCount struct {
  PostID  int
  Title   string
  Comments int
}

rows, _ := db.Query(`
  SELECT p.id, p.title, COUNT(c.id) as comment_count
  FROM posts p
  LEFT JOIN comments c ON c.post_id = p.id
  GROUP BY p.id
`)
```

## Pagination

```go
// Fetch page of results
const pageSize = 10
offset := (page - 1) * pageSize

rows, _ := db.Query(`
  SELECT id, title, created_at
  FROM posts
  ORDER BY created_at DESC
  LIMIT $1 OFFSET $2
`, pageSize, offset)

// Also get total count for pagination UI
var total int
db.QueryRow("SELECT COUNT(*) FROM posts").Scan(&total)
```

## Sorting

```go
// Safe sorting with allowlist
allowedCols := map[string]bool{
  "created_at": true,
  "title": true,
  "status": true,
}

sortCol := "created_at"  // default
if allowedCols[userSort] {
  sortCol = userSort
}

sortDir := "DESC"
if userDir == "asc" {
  sortDir = "ASC"
}

// Use sprintf for column names (they can't be parameters)
query := fmt.Sprintf(`
  SELECT id, title FROM posts
  ORDER BY %s %s
`, sortCol, sortDir)
```

## Efficient Indexes

```sql
-- Create indexes on frequently filtered columns
CREATE INDEX idx_posts_user_id ON posts(user_id);
CREATE INDEX idx_posts_created_at ON posts(created_at DESC);

-- Composite index for multi-column queries
CREATE INDEX idx_posts_user_status ON posts(user_id, status);

-- Partial index for common filters
CREATE INDEX idx_active_posts ON posts(user_id) WHERE is_active = true;
```

## Transaction Handling

```go
// Begin transaction
tx, _ := db.Begin()

// Execute multiple statements
tx.Exec("INSERT INTO users (name) VALUES ($1)", name)
tx.Exec("INSERT INTO audit_log (action) VALUES ($1)", "user_created")

// Rollback on error
if err != nil {
  tx.Rollback()
  return err
}

// Commit if successful
tx.Commit()
```

## Bulk Operations

```go
// Bad: N queries
for _, user := range users {
  db.Exec("INSERT INTO users (name, email) VALUES ($1, $2)", user.Name, user.Email)
}

// Good: Single batch insert
query := `
  INSERT INTO users (name, email) VALUES
  ($1, $2), ($3, $4), ($5, $6)
`
db.Exec(query, users[0].Name, users[0].Email, users[1].Name, users[1].Email, ...)

// Best: Bulk with COPY (PostgreSQL)
stmt := "COPY users (name, email) FROM STDIN"
for _, user := range users {
  // Write to COPY stream
}
```

## Query Performance Analysis

```sql
-- Use EXPLAIN to see execution plan
EXPLAIN ANALYZE
SELECT * FROM posts WHERE user_id = 1 ORDER BY created_at DESC;

-- Look for:
-- - Sequential Scan (should use index)
-- - Seq Scan (high cost, add index)
-- - Filter (push condition earlier)
-- - Sort (ensure correct index order)
```

## Complexity Annotations

```go
// Complexity: O(n log n) — sorts all results
// Use with pagination for large datasets
func FetchPostsSorted(ctx context.Context, userID int) ([]Post, error) {
  // SELECT * FROM posts WHERE user_id = $1 ORDER BY created_at DESC
}

// Complexity: O(1) — indexed lookup by primary key
func GetPostByID(ctx context.Context, id int) (*Post, error) {
  // SELECT * FROM posts WHERE id = $1
}

// Complexity: O(n) — full scan if no index on status
// Requires index for production use
func GetActiveUsers(ctx context.Context) ([]User, error) {
  // SELECT * FROM users WHERE is_active = true
  // CREATE INDEX idx_active_users ON users(is_active)
}
```

## Common Patterns

**Get or Create:**
```go
// Try to fetch
var user User
err := db.QueryRow("SELECT id FROM users WHERE email = $1", email).Scan(&user.ID)

if err == sql.ErrNoRows {
  // Create if not found
  db.Exec("INSERT INTO users (email) VALUES ($1)", email)
}
```

**Update with Timestamp:**
```go
query := `
  UPDATE users 
  SET name = $1, updated_at = NOW()
  WHERE id = $2
  RETURNING updated_at
`
```

**Soft Delete:**
```go
// Mark as deleted instead of removing
UPDATE users SET deleted_at = NOW() WHERE id = $1;

-- Always filter active records in queries
SELECT * FROM users WHERE deleted_at IS NULL;
```
