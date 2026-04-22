# AGENTS.md — API & Types

## Scope

This document covers API schema definitions, type definitions, and protocol buffers. Refer here when adding API types, modifying field definitions, or updating message structures.

## File Index

### API Types (REST)
| File | Purpose |
|------|---------|
| `api/types.go` | TODO: Request/response struct definitions |
| `api/validation.go` | TODO: Input validation rules |

### Protocol Buffers (gRPC)
| Directory | Purpose |
|-----------|---------|
| `proto/v1/` | TODO: .proto message definitions |
| `proto/v1/service.proto` | TODO: Service definitions |

### Generated Code
| Directory | Purpose |
|-----------|---------|
| `api/gen/` | Auto-generated from .proto (do not edit) |

## Key Types

```go
// REST API Examples
type CreateRequest struct {
    Name string `json:"name" validate:"required,min=1,max=255"`
}

type CreateResponse struct {
    ID        int64     `json:"id"`
    Name      string    `json:"name"`
    CreatedAt time.Time `json:"created_at"`
}

type ErrorResponse struct {
    Error   string `json:"error"`
    Code    string `json:"code"`
    Details string `json:"details,omitempty"`
}
```

```protobuf
// gRPC Examples
message CreateRequest {
    string name = 1;
}

message CreateResponse {
    int64 id = 1;
    string name = 2;
    google.protobuf.Timestamp created_at = 3;
}

service YourService {
    rpc Create(CreateRequest) returns (CreateResponse);
}
```

## Change Patterns

### Adding a New REST Endpoint Type
1. Create request struct with `json` tags:
   ```go
   type GetUserRequest struct {
       ID int64 `json:"id" validate:"required,min=1"`
   }
   ```
2. Create response struct:
   ```go
   type GetUserResponse struct {
       ID    int64  `json:"id"`
       Name  string `json:"name"`
       Error string `json:"error,omitempty"`
   }
   ```
3. Add validation rules in `api/validation.go`
4. Document in OpenAPI/Swagger if applicable
5. Update `api/types.go` file index
6. Add test fixtures and test cases

### Adding a gRPC Message
1. Define in `.proto` file with field numbering (1-10 reserved for core, 11+ for features):
   ```protobuf
   message YourMessage {
       int64 id = 1;           // Immutable identifier
       string name = 2;        // Mutable field
       reserved 3 to 10;       // Reserved for core fields
   }
   ```
2. Run `make generate` to create Go types
3. Document field meanings in comments
4. Update this AGENTS.md file index
5. Add corresponding handler/service implementation

### Adding a gRPC Service Method
1. Define RPC in `.proto`:
   ```protobuf
   service YourService {
       rpc Create(CreateRequest) returns (CreateResponse) {}
   }
   ```
2. Run `make generate`
3. Implement method in server struct
4. Add middleware (auth, logging, metrics)
5. Add comprehensive error handling
6. Document error codes in proto comments

### Versioning API Changes
1. Never modify existing message fields — deprecate instead:
   ```protobuf
   message YourMessage {
       int64 id = 1;
       string old_field = 2 [deprecated = true];
       string new_field = 3;
   }
   ```
2. Add new service version if breaking changes needed:
   - `YourServiceV1` (old)
   - `YourServiceV2` (new)
3. Support both versions during deprecation period
4. Document migration path for clients

## Field Numbering (gRPC)
- Fields 1-10: Core, immutable fields (ID, timestamps, identifiers)
- Fields 11+: Feature-specific fields
- Use `reserved` keyword to prevent field ID reuse
- Never reuse field numbers

## Validation Rules
- All string fields: `required` and `max_length` constraints
- Numeric IDs: `required, min=1`
- Enums: Define explicitly, document valid values
- Nested messages: Validate recursively

## Documentation Standards
- Every message field must have a comment explaining purpose
- Every RPC must document error codes
- Example: `// User ID. Must be > 0.`
- Link to design docs or tickets when non-obvious

## Before Committing
- `make generate` updates generated code
- `make gen-check` verifies all proto changes were regenerated
- No manual edits to generated files in `api/gen/`
- Field numbering is correct and documented
- This file index is updated
