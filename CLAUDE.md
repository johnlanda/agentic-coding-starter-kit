# CLAUDE.md — {{PROJECT_NAME}}

## Project Overview

{{PROJECT_NAME}} is a {{PROJECT_DESCRIPTION}}.

**License:** {{LICENSE}} | **Language:** {{PRIMARY_LANGUAGE}} | **Module:** `{{MODULE_PATH}}`

> **Note:** This is the primary development repository — most code changes happen here.

## Repository Structure

```
{{PROJECT_NAME}}/
├── api/
│   └── v1alpha1/               # TODO: API definitions and types
├── cmd/
│   ├── main.go                 # TODO: Primary binary entrypoint
│   └── {{COMPONENT}}/main.go   # TODO: Additional component binaries
├── internal/
│   ├── {{PACKAGE}}/            # TODO: Core business logic
│   ├── store/                  # TODO: Data persistence layer
│   └── config/                 # TODO: Configuration management
├── frontend/                   # TODO: Web UI (React + TypeScript + Vite)
├── infra/                      # TODO: Infrastructure as Code
├── test/                       # Integration and E2E tests
├── Makefile
└── README.md
```

## Architecture

### High-Level Design

{{ARCHITECTURE_OVERVIEW}}

### Key Components

- **Backend** — TODO: Describe main backend service
- **Frontend** — TODO: Describe web interface (if applicable)
- **{{COMPONENT_NAME}}** — TODO: Describe specialized component
- **APIs** — TODO: Describe API layer (REST, gRPC, etc.)

## Architectural Constraints

**Hard rule:** {{CONSTRAINT_1}}

**Prohibited:** {{LIST_OF_PROHIBITED_PATTERNS}}

**Permitted:** {{LIST_OF_PERMITTED_APPROACHES}}

If a feature cannot be expressed through permitted approaches, consider contributing upstream or refactoring the design.

## Development Conventions

- TODO: Follow language-specific conventions from style guide
- TODO: Document Big O complexity for hot-path functions
- TODO: All services expose OTEL instrumentation
- TODO: Code must pass linting before merge
- TODO: API changes require corresponding documentation updates
- TODO: Frontend components use the design system (no hardcoded colors)

## Module Map

Route implementation tasks to the appropriate AGENTS.md file:

| Task | Location |
|------|----------|
| Add/modify an API type or endpoint | [`api/AGENTS.md`](api/AGENTS.md) |
| TODO: Change {{COMPONENT}} logic | [`internal/{{PACKAGE}}/AGENTS.md`](internal/{{PACKAGE}}/AGENTS.md) |
| TODO: Modify data store or migrations | [`internal/store/AGENTS.md`](internal/store/AGENTS.md) |
| TODO: Add a new CLI command | [`cmd/AGENTS.md`](cmd/AGENTS.md) |
| Add/modify a frontend page or component | [`frontend/AGENTS.md`](frontend/AGENTS.md) |
| TODO: Infrastructure or deployment | [`infra/AGENTS.md`](infra/AGENTS.md) |

## Quick Reference

| Task | Command |
|------|---------|
| Build | `make build` |
| Unit tests | `make test` |
| Integration tests | `make test-integration` |
| Lint | `make lint` |
| Generate code (CRDs, mocks, etc.) | `make generate` |
| Verify generated code | `make gen-check` |
| Verify AGENTS.md coverage | `make check-agents-docs` |
| Frontend dev server | `cd frontend && npm run dev` |
| Frontend type check | `cd frontend && npx tsc --noEmit` |
| Full local dev | `make up` |
| Tear down | `make down` |

## Development Workflow

1. **Check the task board:** Review open issues before starting work
2. **Write tests first:** Unit tests for logic, E2E tests for user workflows
3. **Run linter:** Ensure code passes all linting rules
4. **Update docs:** Modify CLAUDE.md and AGENTS.md as needed
5. **Verify generated code:** Run `make gen-check` for any schema changes
6. **Self-review before pushing:** Check for test coverage, documentation, and style

## Task Tracking Rule

Every implementation task MUST have a corresponding GitHub issue on the project board before work begins.

## Code Documentation Standards

- **Godoc/JSDoc:** All public functions must have documentation comments
- **Big O complexity:** Hot-path functions must document time/space complexity
- **Type clarity:** Use explicit types; avoid generic interfaces when possible
- **Examples:** Complex APIs benefit from usage examples in comments

## Customization

When forking this template:

1. Replace all `{{PLACEHOLDER}}` values with project-specific content
2. Update the Repository Structure diagram to match your layout
3. Remove TODO items that don't apply; keep only relevant ones
4. Create AGENTS.md files for each major module
5. Update Quick Reference table with your actual Makefile targets
