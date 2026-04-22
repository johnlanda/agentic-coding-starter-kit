# Agentic Coding Starter Kit

A reference architecture for Claude Code skills, hooks, subagents, and Model Context Protocol (MCP) integration.

This is a **template repository** — fork it, customize the placeholders, and start building with Claude as an agentic coding partner.

## Quick Start

1. **Clone or fork this repository:**
   ```bash
   git clone https://github.com/tetratelabs/agentic-coding-starter-kit.git
   cd agentic-coding-starter-kit
   ```

2. **Customize CLAUDE.md:**
   - Replace all `{{PLACEHOLDER}}` values with your project details
   - Update the Repository Structure diagram to match your layout
   - Remove TODO items that don't apply to your project

3. **Set up local configuration:**
   ```bash
   cp .claude/settings.local.json.example .claude/settings.local.json
   cp .mcp.json.example .mcp.json
   ```
   Edit these files to add your local permissions and MCP servers.

4. **Start developing:**
   - Claude Code reads `.claude/settings.json` for hooks and safety rules
   - Update AGENTS.md files as you add modules
   - Run `/design-review` after frontend changes (if applicable)

## What's Included

| File | Purpose |
|------|---------|
| **CLAUDE.md** | Root project context (customize placeholders) |
| **frontend/CLAUDE.md** | Frontend-specific conventions and tech stack |
| **backend/CLAUDE.md** | Backend conventions, commands, and database rules |
| **infrastructure/CLAUDE.md** | Infrastructure safety rules and IaC patterns |
| **frontend/AGENTS.md** | Frontend file index and component patterns |
| **backend/AGENTS.md** | Backend file index, data flow, and change patterns |
| **backend/api/AGENTS.md** | API types and gRPC message patterns |
| **.claude/settings.json** | Shared hooks config (destructive command blocks, secret detection) |
| **.claude/settings.local.json.example** | Example local permissions (copy to settings.local.json) |
| **.mcp.json.example** | Example MCP server configuration |

## Customization Guide

### First Steps
1. Edit `CLAUDE.md` — replace all `{{PLACEHOLDER}}` values
2. Customize the module map to reflect your actual modules
3. Update Quick Reference table with your Makefile targets
4. Create AGENTS.md files for each major module (frontend, backend, database, etc.)

### Per-Component Setup
- **Frontend:** Verify tech stack in `frontend/CLAUDE.md`, update component paths
- **Backend:** Specify language, database, API protocol in `backend/CLAUDE.md`
- **Infrastructure:** Choose IaC tool (Terraform, Helm, etc.) in `infrastructure/CLAUDE.md`

### Adding New Modules
1. Create a new AGENTS.md for the module (copy the pattern from existing ones)
2. Add an entry to the Module Map in root CLAUDE.md
3. Document scope, file index, key types, and change patterns

## Hooks Overview

The included `.claude/settings.json` provides safety hooks:

- **PreToolUse hooks:**
  - Blocks destructive commands (`rm -rf /`, force push to main, DROP TABLE, etc.)
  - Detects potential secrets in bash commands (API_KEY=, PASSWORD=, etc.)

- **PostToolUse hooks:**
  - Reminds you to run `/design-review` after frontend changes
  - Prompts AGENTS.md updates when source files are modified

## Best Practices

### Development Workflow
1. Check the task board (create GitHub issues for all implementation tasks)
2. Write tests before implementing features
3. Run linter and verify type checking before commit
4. Update AGENTS.md file index if you add/rename files
5. Document Big O complexity for hot-path functions

### Documentation Standards
- Use godoc/JSDoc for all public functions
- Include usage examples in complex API docstrings
- Link to design docs or GitHub issues for non-obvious decisions
- Keep CLAUDE.md and AGENTS.md in sync with code structure

### Code Review Checklist
- Tests pass (unit and integration)
- Linter and type checker pass
- Documentation updated (godoc, AGENTS.md, CLAUDE.md)
- AGENTS.md file index updated for new/renamed files
- Design review complete (run `/design-review` for frontend)

## Skills Integration

When working with Claude Code, these skills are available:

- `change-patterns` — Cross-cutting architectural changes
- `component-library` — Frontend component inventory and usage
- `/design-review` — Frontend design system compliance check
- `/brand-guidelines` — Brand and design token decisions
- `init` — Initialize new CLAUDE.md files

## Key Rules

**Hard rule: Every implementation task needs a GitHub issue.** Create the issue before starting work.

**Hard rule: Never apply infrastructure changes without a plan review.**

**Hard rule: All public functions must have documentation comments.**

## Directory Structure

```
agentic-coding-starter-kit/
├── .claude/
│   ├── settings.json                     # Shared hooks (safety + compliance)
│   ├── settings.local.json.example       # Personal permissions (copy to .local.json)
│   ├── skills/
│   │   ├── brand-guidelines/SKILL.md     # Design system tokens and patterns
│   │   ├── design-review/SKILL.md        # Post-edit compliance checker
│   │   ├── component-library/            # UI component inventory
│   │   │   ├── SKILL.md
│   │   │   └── reference/               # Progressive disclosure docs
│   │   ├── wireframe/                    # Interactive HTML wireframes
│   │   │   ├── SKILL.md
│   │   │   └── template.html
│   │   ├── database/                     # Migration and query patterns
│   │   │   ├── SKILL.md
│   │   │   └── reference/
│   │   ├── api-design/SKILL.md           # API contracts and conventions
│   │   ├── infrastructure/SKILL.md       # IaC and deployment patterns
│   │   ├── kanban/                       # Project board management
│   │   │   ├── SKILL.md
│   │   │   └── issue-template.md
│   │   ├── prd/                          # Product requirements workflow
│   │   │   ├── SKILL.md
│   │   │   └── template.md
│   │   └── documentation/               # Docs standards and maintenance
│   │       ├── SKILL.md
│   │       └── reference/
│   └── agents/
│       ├── security-reviewer.md          # Vulnerability scanner (Opus)
│       ├── performance-reviewer.md       # Complexity and perf checker
│       ├── design-reviewer.md            # Brand compliance checker
│       ├── test-writer.md                # Test generation specialist
│       └── migration-planner.md          # DB schema change planner
├── .mcp.json.example                     # MCP server config template
├── CLAUDE.md                             # Root project context (customize!)
├── Makefile                              # Build, test, lint, validate targets
├── frontend/
│   ├── CLAUDE.md                         # Frontend conventions
│   └── AGENTS.md                         # Frontend file index and patterns
├── backend/
│   ├── CLAUDE.md                         # Backend conventions
│   ├── AGENTS.md                         # Backend file index and patterns
│   └── api/AGENTS.md                     # API types and patterns
├── infrastructure/
│   └── CLAUDE.md                         # IaC safety rules
└── tools/hack/
    ├── check-agents-docs.sh              # Verify AGENTS.md coverage
    └── check-design.sh                   # Verify no hardcoded hex colors
```

## Links

- [Claude Code Documentation](https://code.claude.com/docs)
- [Model Context Protocol (MCP) Docs](https://modelcontextprotocol.io/)
- [Storybook Docs](https://storybook.js.org/)

## License

Apache-2.0

---

**Ready to start?** Edit `CLAUDE.md` and begin customizing this template for your project.
