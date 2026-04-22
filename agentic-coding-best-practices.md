# Agentic Coding Best Practices

**A Reference Architecture for Skills, Hooks, Subagents, and MCP in Full-Stack Software Engineering**

*Jonathan Landa — April 2026*

*Grounded in empirical research, official Anthropic documentation, and production experience.*

## Table of Contents

1. [Executive Summary](#1-executive-summary)
2. [The Spectrum: Deterministic to Non-Deterministic](#2-the-spectrum-deterministic-to-non-deterministic)
3. [The Five Extension Types](#3-the-five-extension-types)
4. [Reference Architecture](#4-reference-architecture)
5. [Layer 1: CLAUDE.md — Always-On Context](#5-layer-1-claudemd--always-on-context)
6. [Layer 2: Skills — On-Demand Knowledge](#6-layer-2-skills--on-demand-knowledge)
7. [Layer 3: Hooks — Deterministic Quality Gates](#7-layer-3-hooks--deterministic-quality-gates)
8. [Layer 4: Subagents — Isolated Specialists](#8-layer-4-subagents--isolated-specialists)
9. [Layer 5: MCP — External Tool Integration](#9-layer-5-mcp--external-tool-integration)
10. [Documentation and Progressive Disclosure](#10-documentation-and-progressive-disclosure)
11. [Full-Stack Domain Patterns](#11-full-stack-domain-patterns)
12. [Measurable Impact: What the Data Says](#12-measurable-impact-what-the-data-says)
13. [Bootstrapping a New Project](#13-bootstrapping-a-new-project)
14. [Case Studies from Production](#14-case-studies-from-production)
15. [Anti-Patterns and Failure Modes](#15-anti-patterns-and-failure-modes)
16. [Sources and References](#16-sources-and-references)

---

## 1. Executive Summary

This document defines a recommended pattern for organizing Claude Code skills, hooks, subagents, and MCP servers in full-stack software projects. It draws on three sources of evidence: Anthropic's official documentation on skill authoring, hooks, and subagents; academic research on balancing deterministic validation with non-deterministic AI agent workflows; and production experience from two real-world projects (Litmus and Synapse) that have implemented these patterns at scale.

The central argument is that agentic coding works best when organized along a spectrum from hard deterministic enforcement to flexible probabilistic guidance. The research is clear: AI-generated code produces 1.7x more defects than human-written code (CodeRabbit 2025), but teams that bolt AI assistance into proper deterministic quality gates see up to 3x productivity gains (CodeScene 2025). The difference is architecture, not tooling.

This guide provides a five-layer reference architecture that any engineering team can use to bootstrap new projects with the right balance of automation, safety, and flexibility across frontend, backend, database, API, and infrastructure concerns.

### Key Principles

- **Deterministic scaffolding, probabilistic intelligence.** Use hooks for enforcement, skills for guidance.
- **Context is the constraint.** Claude's context window fills fast; manage it aggressively with subagents and progressive disclosure.
- **Verification is the highest-leverage investment.** Include tests, screenshots, or expected outputs so Claude can check its own work.
- **Maturity is progressive.** Start conversational, graduate to CLAUDE.md instructions, then automate with hooks as workflows stabilize.
- **Measure everything.** Without baselines, you cannot distinguish productivity gains from productivity theater.

---

## 2. The Spectrum: Deterministic to Non-Deterministic

Academic research and industry practice converge on a key insight: AI agent systems operate on a spectrum, not a binary choice. The optimal architecture combines deterministic control flow for governance with autonomous AI intelligence for reasoning.

### The Enforcement Hierarchy

From hardest to softest enforcement, you have five distinct levels:

| Layer | Mechanism | Enforcement | Bypass Risk |
|-------|-----------|-------------|-------------|
| 5 (Hardest) | Hooks with exit code 2 | Cannot be bypassed; blocks execution | Zero |
| 4 | Automated review subagents | Must pass before commit; parallel execution | Low |
| 3 | Pre-commit validators | Linting, type checking, test scripts | Low (if CI enforces) |
| 2 | CLAUDE.md guidance | Advisory; can be ignored under context pressure | Medium |
| 1 (Softest) | Conversational feedback | User review in the loop | High |

### When to Use Each Level

The Salesforce research framework (2025) provides a useful heuristic: use deterministic approaches when you need consistency, regulatory adherence, and full transparency; use non-deterministic approaches when you need flexibility, adaptation, and context-awareness. Real-world deployments blend both strategically.

Martin Fowler's "harness engineering" concept reinforces this: shift execution control into explicit, deterministic, machine-readable workflows where the LLM becomes a controlled tool invoked for specific, well-defined tasks within bounded paths.

### The Degrees of Freedom Model

Anthropic's skill authoring documentation introduces a valuable mental model for calibrating how prescriptive your instructions should be:

| Freedom Level | When to Use | Example |
|---------------|-------------|---------|
| High (text-based) | Multiple valid approaches, context-dependent | Code review guidance with many valid strategies |
| Medium (pseudocode) | Preferred pattern exists, some variation OK | Report generation templates with flexible content |
| Low (exact scripts) | Operations are fragile, consistency critical | Database migrations that must execute in exact order |

The analogy is physical: a narrow bridge with cliffs on each side needs specific guardrails (low freedom). An open field only needs a general direction (high freedom). Match the specificity of your instructions to the fragility of the task.

---

## 3. The Five Extension Types

Claude Code provides five distinct extension mechanisms, each solving a different class of problem. Understanding when to use each is the foundation of a well-architected project.

| Extension | Purpose | Invocation | Best For |
|-----------|---------|------------|----------|
| CLAUDE.md | Always-on context, rules, conventions | Always loaded automatically | Persistent rules every session needs |
| Skills | On-demand knowledge and workflows | By Claude (auto) or user (`/skill`) | Reusable domain knowledge, repeatable workflows |
| Hooks | Deterministic automation at lifecycle points | Automatic at lifecycle events | Quality gates, safety policies, guaranteed execution |
| Subagents | Isolated context for specialized tasks | By Claude via delegation | Preserving main context, parallel execution |
| MCP Servers | External tool integration | Via tool calls in conversation | Connecting to databases, APIs, external services |

### How They Interact

These extensions are not isolated; they form a composable system. Skills can embed hooks that only fire when the skill is active. Subagents can preload skills for specialized knowledge. Hooks can trigger subagent reviews. MCP servers provide the external data that skills and subagents need to make informed decisions.

The key architectural insight from Anthropic's documentation: hooks represent the enforcement layer where you make Claude follow rules unconditionally. No amount of polite instruction in CLAUDE.md can match a hard exit code 2 in a hook. Skills represent the advisory layer where Claude uses judgment about when and how to apply knowledge.

### Configuration Scope and Shareability

| Location | Scope | Shareable via Git |
|----------|-------|-------------------|
| `~/.claude/settings.json` | All projects (personal) | No |
| `.claude/settings.json` | Single project | Yes (recommended) |
| `.claude/settings.local.json` | Single project | No (add to `.gitignore`) |
| `.claude/skills/*/SKILL.md` | On-demand per skill | Yes |
| `.claude/agents/*.md` | On-demand per subagent | Yes |
| `.mcp.json` | MCP server connections | Yes (if no secrets) |

The recommended pattern is to check `.claude/settings.json`, skills, agents, and `.mcp.json` into version control so the entire team shares the same Claude Code configuration. Personal overrides go in `settings.local.json`, which is gitignored.

---

## 4. Reference Architecture

The following directory structure represents the recommended layout for a full-stack project. It is derived from patterns observed in production (Litmus and Synapse projects) and validated against Anthropic's official documentation.

### Recommended Directory Structure

```
.claude/
  settings.json                  # Shared hooks, env vars, team config
  settings.local.json            # Personal overrides (gitignored)
  skills/
    brand-guidelines/            # Visual identity and design tokens
      SKILL.md
    design-review/               # Post-edit compliance checker
      SKILL.md
    component-library/           # UI component patterns and usage
      SKILL.md
      reference/                 # Progressive disclosure subdocs
        forms.md
        data-display.md
        navigation.md
    wireframe/                   # Interactive wireframe generation
      SKILL.md
      template.html
    database/                    # Migration and schema patterns
      SKILL.md
      reference/
        migrations.md
        queries.md
    api-design/                  # API contract and endpoint patterns
      SKILL.md
    infrastructure/              # IaC and deployment patterns
      SKILL.md
    kanban/                      # Project board management
      SKILL.md
      issue-template.md
    prd/                         # Product requirements workflow
      SKILL.md
      template.md
  agents/
    security-reviewer.md         # Security vulnerability scanner
    performance-reviewer.md      # Performance and complexity checker
    design-reviewer.md           # Brand and design system compliance
    test-writer.md               # Test generation specialist
.mcp.json                        # MCP server connections
CLAUDE.md                        # Root-level always-on context
frontend/CLAUDE.md               # Frontend-specific context
backend/CLAUDE.md                # Backend-specific context
infrastructure/CLAUDE.md         # IaC-specific context
```

### Architecture Decision Flow

When deciding where to encode a piece of knowledge or a rule, follow this decision tree:

1. **Must it execute every time, without exception?** Use a Hook (exit code 2 for blocking).
2. **Is it project-wide context needed every session?** Put it in CLAUDE.md (keep under 200 lines).
3. **Is it domain knowledge invoked on demand?** Create a Skill with progressive disclosure.
4. **Does it need isolated context or parallel execution?** Define a Subagent.
5. **Does it connect to an external service?** Configure an MCP Server.

If you find yourself writing the same CLAUDE.md instruction repeatedly and it is critical, promote it to a hook. If a hook is too rigid for the use case, demote it to a skill. The system is designed for this kind of iterative refinement.

---

## 5. Layer 1: CLAUDE.md — Always-On Context

CLAUDE.md files are automatically loaded into every conversation. They represent the persistent background knowledge that Claude needs regardless of what task is being performed. This makes them the most important file in your project's Claude Code configuration, and also the most abused.

### Root-Level CLAUDE.md (100–200 Lines Maximum)

The root CLAUDE.md should contain only information that, if missing, would cause Claude to make mistakes. Every line has a token cost that persists across the entire conversation. Ruthlessly prune anything that is not strictly necessary.

**What belongs in root CLAUDE.md:**

- Critical universal rules (e.g., "never modify the database schema without creating a migration")
- Quick command references (how to build, test, lint, deploy)
- Repository etiquette (branch naming, PR conventions, commit message format)
- Key architectural decisions and constraints
- Common gotchas and non-obvious behaviors
- Module routing map directing Claude to the right subdirectory CLAUDE.md files

**What does NOT belong:**

- Detailed API documentation (use a skill with progressive disclosure)
- Full design system specifications (use a `brand-guidelines` skill)
- Step-by-step workflow instructions (use skills)
- Information Claude already knows from training data

### Subdirectory CLAUDE.md Files (50–100 Lines)

Claude automatically loads both the root and local CLAUDE.md files when working with files in a subdirectory. This enables per-package context in monorepo structures without bloating the main conversation.

Example: A `frontend/CLAUDE.md` might contain component naming conventions, state management patterns, and the command to start Storybook. A `backend/CLAUDE.md` might contain API versioning rules and database connection patterns.

### Production Example: Synapse CLAUDE.md

The Synapse project's root CLAUDE.md demonstrates effective patterns: it documents the project architecture and CRD API groups, lists hard rules (no new services in the data path, every task must have a GitHub issue), provides a module routing map directing Claude to domain-specific AGENTS.md files, and includes a complete quick-reference command table. Critically, it also enforces that frontend changes must use the `/frontend-design` skill and pass `/design-review` after modification.

---

## 6. Layer 2: Skills — On-Demand Knowledge

Skills provide reusable domain knowledge and repeatable workflows that Claude invokes when needed. Unlike CLAUDE.md, skills have zero context cost until they are activated. This makes them ideal for detailed reference material, domain-specific guidance, and multi-step workflows.

### Skill File Organization

Anthropic recommends a progressive disclosure pattern where the SKILL.md serves as the entry point (under 500 lines optimal) and supporting files are loaded on demand:

```
skill-name/
  SKILL.md                  # Quick start + navigation (loaded on invoke)
  reference/                # Detailed docs (loaded only when needed)
    forms.md
    queries.md
  scripts/                  # Executable utilities (run, not loaded)
    validate.sh
    generate.py
```

### Description Best Practices

Skill descriptions are critical for discovery. Claude decides whether to invoke a skill based on its description, so poorly written descriptions mean your skill never gets used.

- **Always use third-person perspective.** Descriptions inject into the system prompt; inconsistent POV breaks discovery.
- **Front-load the use case.** Descriptions are capped at 250 characters in skill listings.
- **Be specific and include trigger terms.** Describe both what the skill does AND when to use it.

### Recommended Skill Categories for Full-Stack Projects

| Category | Skill Name | Purpose | Trigger Examples |
|----------|------------|---------|------------------|
| Frontend | brand-guidelines | Visual identity, colors, typography, spacing tokens | Any UI work, theming, component styling |
| Frontend | design-review | Post-modification compliance checker | After editing components or pages |
| Frontend | wireframe | Interactive HTML wireframe generation | New feature planning, layout exploration |
| Frontend | component-library | Component patterns and usage guide | Building new UI components |
| Backend | api-design | API contract patterns, endpoint conventions | Creating or modifying API endpoints |
| Backend | database | Migration patterns, query optimization | Schema changes, query writing |
| Process | kanban | GitHub project board management | Task creation, sprint management |
| Process | prd | Product requirements document creation | Feature planning, specifications |
| Infra | infrastructure | IaC patterns, deployment config | Terraform, Helm, CI/CD changes |

### Production Pattern: Brand Guidelines as Living Design System

Both the Litmus and Synapse projects demonstrate an effective pattern: encoding the complete brand identity as a Claude Code skill. The Litmus "Reagent" brand guidelines skill includes color palettes with hex codes, typography scales, spacing tokens, component patterns, animation inventory, dark mode rules, copywriting tone, and data visualization principles. The Synapse "Action Potential" brand guidelines skill follows the same structure with its own identity.

The key insight is that these are not just static reference documents. They integrate with other skills (wireframe generation uses brand tokens, design review checks against brand rules) and with hooks (PostToolUse triggers design review when components change). This creates a closed loop where the design system is both the source of truth and the enforcement mechanism.

### Conciseness Is Critical

Anthropic's documentation emphasizes challenging each piece of information: "Does Claude really need this explanation? Can I assume Claude knows this? Does this paragraph justify its token cost?" A 50-token skill that gets right to the point outperforms a 150-token skill that over-explains. Test skills across model sizes: what works for Opus may need more detail for Haiku.

---

## 7. Layer 3: Hooks — Deterministic Quality Gates

Hooks are the enforcement layer of your Claude Code configuration. They fire at specific lifecycle points and can block operations that violate your quality policies. Unlike CLAUDE.md (advisory) and skills (invoked by judgment), hooks execute deterministically, every time, without exception.

### Hook Lifecycle Events

Hooks fire at 17 points in Claude Code's workflow. The most architecturally significant are:

| Event | Can Block | Primary Use Case |
|-------|-----------|------------------|
| PreToolUse | Yes | Validate or modify commands before execution; enforce safety policies |
| PostToolUse | No | Logging, quality gates, test execution, compliance reminders |
| PostToolUseFailure | No | Error handling, recovery suggestions |
| PermissionRequest | Yes | Auto-approve safe commands, apply permission rules programmatically |
| Stop | Yes | Enforce exit criteria (e.g., tests must pass before session ends) |
| SessionStart | No | Environment setup, configuration persistence |

### Exit Code Behavior (Critical)

Understanding exit codes is essential for writing effective hooks:

- **Exit code 0:** Success. Parses JSON output, continues execution normally.
- **Exit code 2:** BLOCKING error. Prevents the action and sends stderr to Claude. This is the enforcement mechanism.
- **Exit code 1:** Non-blocking error. Logs error but continues execution. Important: exit code 1 does NOT block.

For policies that must be enforced, always use exit code 2. Exit code 1 is for logging and telemetry, not enforcement.

### Hook Configuration Schema

Hooks use a three-layer configuration: the event name specifies when, the matcher filters which operations, and the handler array defines what runs:

```json
"hooks": {
  "PostToolUse": [                       // Level 1: Lifecycle event
    {
      "matcher": "Write|Edit",           // Level 2: Tool name filter (regex)
      "hooks": [                         // Level 3: Handler array
        {
          "type": "command",
          "command": "./scripts/design-review.sh",
          "timeout": 30
        }
      ]
    }
  ]
}
```

### Production Pattern: Frontend Compliance Hook

The Synapse project implements a PostToolUse hook that detects when Write or Edit tools modify files in `frontend/src/components` or `frontend/src/pages`. When triggered, it injects a reminder to run the `/design-review` skill and verify Storybook stories exist. This creates a lightweight but consistent enforcement loop: every frontend modification automatically triggers a compliance check without blocking development flow.

This pattern exemplifies the recommended maturity progression: Synapse started with conversational reminders ("remember to check the design system"), graduated to CLAUDE.md instructions, and ultimately automated the process with a hook. The hook does not block (it uses PostToolUse, not PreToolUse), but it ensures the review is never forgotten.

### Recommended Hooks for Full-Stack Projects

| Hook | Event | Purpose |
|------|-------|---------|
| Destructive command guard | PreToolUse | Block `rm -rf`, `DROP TABLE`, force push to main via exit code 2 |
| Frontend design review | PostToolUse | Remind to run design-review when components/pages change |
| Migration sequence validator | PreToolUse | Verify database migrations run in correct order |
| Test coverage gate | Stop | Block session completion if test coverage drops below threshold |
| Secret detection | PreToolUse | Block commits containing API keys, tokens, or credentials |
| Lint on save | PostToolUse | Run linter after file edits, inject results as context |
| Storybook story check | PostToolUse | Verify `.stories.tsx` exists for new/modified components |
| API contract validation | PostToolUse | Check OpenAPI spec consistency after endpoint changes |

---

## 8. Layer 4: Subagents — Isolated Specialists

Subagents run in isolated context windows with custom system prompts and scoped tool access. They are the primary mechanism for managing Claude's context budget and enabling parallel execution. Intermediate tool calls and results stay inside the subagent; only the final summary returns to the parent conversation.

### Why Context Isolation Matters

Context is the primary constraint in agentic coding. Every file Claude reads, every command output, every system prompt consumes tokens. Performance degrades as the context window fills. Subagents solve this by offloading investigation to isolated contexts: the subagent explores and reads dozens of files in its own window, and only a synthesized summary returns to the main conversation.

Verified patterns show 30–50% reduction in main conversation context consumption when using subagents for investigation tasks. This directly translates to longer, more productive sessions before context pressure causes quality degradation.

### Parallel Execution for Independent Tasks

When tasks have no dependencies, running them as parallel subagents provides significant speedup. Real-world measurements show code review tasks dropping from 4–6 minutes (sequential: style check, then security check, then coverage check) to 60–90 seconds (all three in parallel). This represents a 4–6x improvement.

### Subagent Definition Pattern

```markdown
# .claude/agents/security-reviewer.md
---
name: security-reviewer
description: Reviews code for security vulnerabilities
tools: Read, Grep, Glob, Bash
model: opus
---

You are a senior security engineer. Review code for:
- Injection vulnerabilities (SQL, XSS, command injection)
- Authentication and authorization flaws
- Secrets or credentials in code
- Insecure data handling patterns
```

### Recommended Subagents for Full-Stack Projects

| Agent | Model | Tools | Purpose |
|-------|-------|-------|---------|
| security-reviewer | opus | Read, Grep, Glob, Bash | Scan for vulnerabilities, credential leaks, injection risks |
| performance-reviewer | sonnet | Read, Grep, Glob, Bash | Check Big O complexity, N+1 queries, bundle size |
| design-reviewer | sonnet | Read, Grep, Glob | Verify brand guidelines, component usage, spacing tokens |
| test-writer | sonnet | Read, Write, Bash | Generate unit/integration tests with proper coverage |
| migration-planner | opus | Read, Grep, Glob | Plan database schema changes with rollback strategy |
| api-contract-checker | sonnet | Read, Grep, Bash | Validate OpenAPI spec against implementation |

### Skill-Subagent Integration

Skills and subagents integrate in two directions. First, a skill can run in isolated subagent context using `context: fork` in its frontmatter, which is ideal for research-heavy skills that need to read many files without polluting the main conversation. Second, a custom subagent definition can preload skills via a `skills` field, injecting the full skill content at startup for immediate domain knowledge.

---

## 9. Layer 5: MCP — External Tool Integration

Model Context Protocol (MCP) servers connect Claude to external services, databases, and tooling that exists outside the local filesystem. They provide the bridge between Claude's reasoning capabilities and the external systems that full-stack applications depend on.

### MCP Configuration

MCP servers are defined in `.mcp.json` at the project root. Each server specifies a command to start the server process and optional arguments:

```json
{
  "mcpServers": {
    "antd": {
      "command": "antd",
      "args": ["mcp"]
    },
    "mycelium": {
      "command": "./mctl",
      "args": ["serve"]
    }
  }
}
```

### Production MCP Patterns

The Litmus project uses the `antd` MCP server for live Ant Design documentation lookup, providing tools like `antd_list`, `antd_info`, `antd_doc`, `antd_demo`, and `antd_token` for real-time component and design token queries. The Synapse project uses the Mycelium MCP server for semantic search over indexed documentation and code, with tools for full-text search, code-specific search, and source listing.

### Recommended MCP Categories

| Category | MCP Server | Tools Provided |
|----------|------------|----------------|
| Design System | Component library MCP (e.g., antd) | Component docs, design tokens, demos, changelogs |
| Code Search | Semantic search MCP (e.g., mycelium) | Full-text search, code search, source indexing |
| Database | Database MCP | Schema inspection, query execution, migration status |
| CI/CD | GitHub Actions / CI MCP | Build status, test results, deployment logs |
| Monitoring | Observability MCP | Error rates, latency metrics, log queries |
| Documentation | Docs MCP | API docs, architecture docs, runbooks |

### MCP + Hook Integration

MCP tools can be gated by hooks for safety. A PreToolUse hook can match against MCP tool patterns (e.g., `mcp__database__write*`) and enforce validation before any write operation to an external service. This combines the flexibility of MCP with the deterministic safety guarantees of hooks.

---

## 10. Documentation and Progressive Disclosure

Documentation is the connective tissue of an agentic coding workflow. Without structured, enforceable documentation practices, skills lose their reference material, hooks have nothing to validate against, and subagents lack the context they need to make informed decisions. This section defines a layered documentation architecture that keeps documentation close to code, progressively disclosed to manage context, and enforced through deterministic validation.

### The Documentation Hierarchy

A full-stack project requires documentation at five distinct levels, each serving a different audience and updated at a different cadence:

| Level | Artifact | Audience | Update Trigger | Enforcement |
|-------|----------|----------|----------------|-------------|
| 1. Inline | Godoc comments, JSDoc, Big O annotations | Next developer reading the function | Every code change | Linter (godoclint, eslint-plugin-jsdoc) |
| 2. Module | AGENTS.md / co-located docs | Developer working in this module | File added, renamed, or architecture changed | `make check-agents-docs` (script validation) |
| 3. Project | CLAUDE.md, README.md | Developer onboarding or switching context | Architecture, commands, or conventions change | PR review (advisory) |
| 4. Component | Storybook stories, DESIGN_SYSTEM.md | Frontend developer, designer | Component added or modified | Hook (PostToolUse) + `make check-design` |
| 5. User-facing | Docs site (Docusaurus, etc.) | End user, operator | User-visible behavior changes | CI link checker + PR review |

### Co-Located Documentation: The AGENTS.md Pattern

The most effective documentation pattern observed in production is co-located module documentation with a routing table in the root CLAUDE.md. This pattern, pioneered in the Synapse project, places an AGENTS.md file at each major module boundary with a consistent internal structure: scope definition, file index table, key types table, data flow diagram, change patterns, entry points, and test locations.

The root CLAUDE.md then contains a module routing map that directs Claude (or a human developer) to the correct AGENTS.md based on their task. This means Claude only reads the documentation for the module it is currently working on, preserving context budget for the actual implementation work.

**Why this works:**

- **Proximity.** Documentation lives next to the code it describes, reducing the chance of drift. When a developer adds a file, the AGENTS.md in the same directory is the natural place to document it.
- **Progressive disclosure.** The routing table costs a few tokens in every session. The full AGENTS.md content (which can be hundreds of lines with file indices and type tables) only loads when Claude actually needs it.
- **Deterministic enforcement.** A Makefile target (`check-agents-docs`) validates that every non-generated source file appears in its corresponding AGENTS.md. This makes documentation a checked artifact, not a best-effort afterthought.
- **Composability with subagents.** When a subagent is delegated a task in a specific module, it can read just that module's AGENTS.md to get full context without loading the entire project's documentation.

### AGENTS.md Internal Structure

Each AGENTS.md should follow a consistent structure so that both humans and Claude can navigate them predictably:

```markdown
## Scope
Covers internal/backend/ and internal/backend/store/.

## File Index
| File | Lines | Description |
|------|-------|-------------|
| server.go | ~149 | Server struct, New(), Start(), Close(). |
| config_service.go | ~1450 | ConfigService: watches CRDs, builds snapshots. |

## Key Types
| Type | File | Purpose |
|------|------|---------|
| ConfigService | config_service.go | Watches mgmt CRDs, builds per-DP config. |

## Data Flow
CRD Watch -> Snapshot Builder -> Proto Conversion -> gRPC Stream

## Change Patterns
### Adding a new gRPC RPC
1. Define RPC in proto/mgmt/v1/...
2. make generate
3. Implement handler in internal/backend/...
```

### Inline Documentation Enforcement

Function-level documentation is the most granular layer and the most likely to be skipped. Linter enforcement makes it non-negotiable. The recommended configuration for Go projects uses `golangci-lint` with the `godoclint` plugin, requiring doc comments on all exported symbols, enforcing that comments start with the symbol name, and requiring package-level documentation comments.

For hot-path functions (per-request, per-sync-cycle, per-reconciliation), a Big O complexity annotation should be included in the godoc comment. The convention is a dedicated line: `// Complexity: O(...) where N = items, K = keys`. This serves both as documentation and as a performance review aid. When a subagent runs a performance review, it can grep for these annotations and flag functions with concerning complexity.

**Frontend equivalent:** For TypeScript/React projects, use `eslint-plugin-jsdoc` with equivalent rules requiring JSDoc on exported functions and components. Storybook's autodocs feature generates component documentation from JSDoc comments and prop types, creating a documentation site from inline documentation.

### Component Documentation: Storybook as Living Docs

Frontend components require a specialized documentation approach. Storybook serves as both a development environment and a documentation generator. When combined with hooks that enforce story file creation, it creates a self-documenting component library.

**The enforcement loop:**

1. Developer creates or modifies a component in `frontend/src/components/`.
2. PostToolUse hook fires, detecting the component path change.
3. Hook injects reminder: "Frontend component modified. Verify Storybook stories exist."
4. Developer creates `ComponentName.stories.tsx` with autodocs tags and variant exports.
5. Storybook auto-generates documentation from JSDoc, prop types, and story definitions.
6. `make check-design` verifies no hardcoded hex colors leaked into the component.

The Synapse project's Storybook configuration includes five addons that form a comprehensive validation suite: `@storybook/addon-docs` for auto-generated documentation, `@storybook/addon-a11y` for accessibility testing, `@storybook/addon-vitest` for unit test integration, `@chromatic-com/storybook` for visual regression testing, and `@storybook/addon-mcp` for AI-assisted component documentation.

### Documentation Site Updates

User-facing documentation (docs sites, API references, operation guides) requires a different update cadence than code-level documentation. The recommended approach is to include documentation site updates as a checked item in the development workflow, with CI validation for broken links and structural consistency.

**When to update the docs site:**

- New user-visible behavior (features, configuration options, CLI commands)
- Changed security model (TLS, RBAC, secrets management)
- New or modified operational procedures (monitoring, troubleshooting)
- API changes (new endpoints, changed parameters, deprecations)

The CLAUDE.md should include a documentation update reminder in its development workflow checklist. The Synapse project's six-step development checklist explicitly includes "Update relevant AGENTS.md if files were added/renamed or architecture changed" and "Update docs site pages (docs/docs/) if user-visible behavior changed" as mandatory steps.

### Recommended Documentation Skill

For projects with complex documentation requirements, a dedicated documentation skill provides on-demand guidance without consuming always-on context. The skill should cover:

| Section | Content | Freedom Level |
|---------|---------|---------------|
| Godoc / JSDoc conventions | Required comment format, symbol naming, complexity annotations | Low (exact format) |
| AGENTS.md maintenance | When to update, required sections, file index verification | Medium (consistent structure) |
| Storybook story patterns | Template for stories, required tags, variant coverage | Medium (template-based) |
| Docs site updates | When to update which section, Docusaurus conventions | High (contextual judgment) |
| README updates | When project-level docs need revision | High (contextual judgment) |

The skill's `reference/` subdirectory can contain templates for each documentation type (AGENTS.md template, story template, docs page template), loaded on demand when Claude is creating documentation in that format.

### Validation Pipeline: Hooks and Make Targets

The complete documentation validation pipeline combines linter enforcement, script validation, and hook reminders into a multi-layered system:

| Validation | Mechanism | When It Runs | Blocks On Failure |
|------------|-----------|--------------|-------------------|
| Godoc / JSDoc completeness | Linter (golangci-lint, eslint) | `make lint` / CI | Yes (CI gate) |
| AGENTS.md file coverage | Shell script (`check-agents-docs`) | `make check-agents-docs` / CI | Yes (CI gate) |
| Generated code freshness | Git diff after regeneration | `make gen-check` / CI | Yes (CI gate) |
| Design system compliance | TypeScript check + hex color grep | `make check-design` / CI | Yes (CI gate) |
| Storybook story existence | PostToolUse hook reminder | On component edit | No (advisory) |
| Docs site broken links | Docusaurus build strict mode | CI on `docs/` changes | Yes (CI gate) |
| AGENTS.md update reminder | CLAUDE.md development checklist | Developer workflow | No (advisory) |

The pattern follows the enforcement hierarchy: hard CI gates for mechanical validation (linting, file coverage, generated code), hook reminders for judgmental tasks (story quality, design review), and advisory checklists for contextual decisions (docs site updates, README revisions). This ensures that documentation that can be validated deterministically is validated deterministically, while documentation that requires human or AI judgment gets consistent prompting without rigid enforcement.

---

## 11. Full-Stack Domain Patterns

Each domain in a full-stack application has different characteristics that influence the optimal mix of skills, hooks, and subagents. This section provides domain-specific recommendations grounded in the research and production patterns documented earlier.

### Frontend and UI/UX

Frontend development benefits most from the skill-hook combination pattern observed in both Litmus and Synapse. The key insight is that design system compliance cannot be enforced through advisory instructions alone because visual consistency requires checking dozens of tokens (colors, spacing, typography, component usage) that are easy to miss.

**Recommended configuration:**

- **Skills:** `brand-guidelines` (complete design system), `wireframe` (interactive prototyping), `component-library` (usage patterns with progressive disclosure), `design-review` (compliance checklist)
- **Hooks:** PostToolUse on `Write|Edit` matching frontend paths to trigger design-review reminder; PostToolUse to verify Storybook stories exist for new components
- **Subagents:** `design-reviewer` for parallel compliance checking; `test-writer` for component test generation
- **MCP:** Component library server for live documentation (e.g., `antd` MCP)

### Backend and APIs

Backend development requires stricter enforcement because mistakes are harder to reverse (database corruption, API contract breaks, security vulnerabilities). The hook layer is heavier here than in frontend.

**Recommended configuration:**

- **Skills:** `api-design` (endpoint conventions, versioning), `database` (migration patterns, query optimization)
- **Hooks:** PreToolUse to block destructive database commands; PostToolUse to validate API contract consistency after endpoint changes; Stop hook to enforce test coverage thresholds
- **Subagents:** `security-reviewer` for vulnerability scanning; `performance-reviewer` for complexity analysis; `migration-planner` for schema change planning
- **MCP:** Database server for schema inspection; monitoring server for error rate context

### Database and Migrations

Database operations sit at the lowest freedom level on the degrees-of-freedom spectrum. Migrations must execute in exact order, rollback strategies must be defined before forward migration, and schema changes can have cascading effects across the entire application. This domain demands the heaviest hook enforcement.

**Recommended configuration:**

- **Skills:** `database` skill with low-freedom instructions (exact scripts, not guidance); reference subdocs for migration templates and query patterns
- **Hooks:** PreToolUse blocking hook to verify migration sequence order; PostToolUse to run migration dry-run after creation; Stop hook requiring rollback script for every forward migration
- **Subagents:** `migration-planner` (Opus model) for complex schema changes requiring multi-step planning

### Infrastructure and Deployment

Infrastructure changes share the low-freedom characteristics of database operations. A misconfigured Terraform plan or Helm chart can bring down production. The recommended approach is to use skills for IaC patterns and templates, with hooks that enforce plan/review cycles before any apply operation.

**Recommended configuration:**

- **Skills:** `infrastructure` skill covering Terraform modules, Helm chart patterns, CI/CD pipeline templates
- **Hooks:** PreToolUse blocking hook to prevent `terraform apply` without plan review; PostToolUse to run `terraform validate` after changes; Secret detection hook for credential leaks in IaC files
- **Subagents:** `infrastructure-reviewer` for parallel validation of Terraform plans; `security-reviewer` for IaC security scanning

---

## 12. Measurable Impact: What the Data Says

Any recommendation must be grounded in measurable outcomes. The academic and industry research provides both encouraging and sobering data that should calibrate your expectations and guide your measurement practices.

### Productivity: The Nuanced Picture

Productivity gains from AI-assisted coding are real but vary dramatically based on context. Early controlled trials showed GitHub Copilot enabling 55.8% faster task completion. However, a rigorous 2025 randomized trial by METR found that experienced open-source developers actually took 19% longer when using AI tools on familiar codebases. The Intercom case study reported a 41% increase in developer time savings, but only after investing in proper governance, evaluation, and infrastructure standardization.

The reconciliation: AI assistance accelerates unfamiliar work (boilerplate, new frameworks, exploration) but can slow down experts on familiar tasks. Teams that see the largest gains invest in the deterministic infrastructure (hooks, quality gates, CI) that catches AI mistakes before they compound.

### Quality: The Defect Problem

CodeRabbit's 2025 state-of-AI report found that AI-generated code produces 1.7x more defects than human-written code. The breakdown is revealing: logic/correctness issues increase by 75%, security vulnerabilities by 1.5–2x, code readability problems by over 3x, and performance inefficiencies by approximately 8x (excessive I/O being the most common). Human reviewers spend 11.8% more rounds reviewing AI code than human code.

These numbers argue strongly for the enforcement hierarchy described in this document. Without deterministic quality gates, AI-assisted development can produce more work but at lower quality, creating a net negative.

### The Code Health Threshold

Research from CodeScene identifies a critical threshold: teams need a Code Health score of 9.4 or higher (on a 1–10 scale) to keep AI-induced bugs manageable. The industry average is only 5.15. This means most codebases are not healthy enough to absorb AI-generated code without significant additional quality investment. The practical implication: before adopting AI coding at scale, invest in your test suite, linting, and code health metrics.

### ROI: The Business Case

For 50 developers at an average salary of $120,000, only a 2.5% productivity improvement is needed to break even with a $150,000 annual tool cost. The 2025 average ROI is $3.70 return per dollar invested, with top performers achieving $10.30 per dollar. However, year-one overhead runs 30–40% for training, token usage, and multi-tool integration. Teams that achieve the highest ROI share a common characteristic: 60–70% daily/weekly developer adoption combined with strong measurement practices.

### Context Management Impact

| Pattern | Measured Improvement |
|---------|----------------------|
| Subagents for investigation | 30–50% reduction in main context consumption |
| Progressive disclosure in skills | Zero token cost until files are actually read |
| `/clear` between unrelated tasks | Consistent performance across session duration |
| Parallel subagent code review | 4–6x speedup over sequential review |
| Blocking hooks (exit code 2) | 100% prevention of targeted dangerous operations |

---

## 13. Bootstrapping a New Project

This section provides a step-by-step guide for bootstrapping a new full-stack project with the recommended Claude Code configuration. Follow this sequence to set up a project that starts with the right architecture from day one.

### Phase 1: Foundation (Day 1)

1. **Create the directory structure.** Set up `.claude/settings.json`, `.claude/skills/`, `.claude/agents/`, and `.mcp.json`.
2. **Write the root CLAUDE.md.** Start with project overview, build/test/lint commands, branch naming conventions, and architectural constraints. Keep it under 100 lines. You will add more as patterns emerge.
3. **Configure essential hooks.** Start with the destructive command guard (PreToolUse blocking `rm -rf`, force push) and secret detection. These are non-negotiable safety nets.
4. **Set up MCP servers.** Connect your component library documentation and any semantic search tools.

### Phase 2: Design System (Week 1)

1. **Create the `brand-guidelines` skill.** Document your color palette, typography, spacing tokens, and component patterns. Use the Litmus and Synapse patterns as templates.
2. **Create the `design-review` skill.** Build a compliance checklist covering colors (no hardcoded hex), components (use design system), spacing (consistent grid), and dark mode (CSS variables).
3. **Wire the frontend compliance hook.** Add a PostToolUse hook on `Write|Edit` matching your frontend paths to remind about design-review.
4. **Create the `wireframe` skill.** Build a template that loads your component library via CDN for rapid prototyping.

### Phase 3: Process (Week 2)

1. **Create the `kanban` skill.** Connect to your project board (GitHub Projects, Linear, Jira) with structured issue templates.
2. **Create the PRD skill.** Build a product requirements workflow with discovery questions, templates, and self-review checklists.
3. **Define review subagents.** Create `security-reviewer`, `performance-reviewer`, and `design-reviewer` agent definitions.
4. **Add subdirectory CLAUDE.md files.** Write `frontend/CLAUDE.md` and `backend/CLAUDE.md` with domain-specific context.

### Phase 4: Maturation (Ongoing)

Monitor which CLAUDE.md instructions get ignored and promote them to hooks. Watch for repeated manual workflows and convert them to skills. Track context usage and delegate heavy investigation to subagents. Measure defect rates, review pass rates, and developer satisfaction to guide further optimization.

---

## 14. Case Studies from Production

### Case Study 1: Litmus — Design System as Code

Litmus is a Tauri-based desktop application for citation verification, built with React and Ant Design 5. Its Claude Code configuration centers on maintaining visual consistency across a complex UI with multiple themes and interaction patterns.

**Configuration:** 8 skills (`antd-design-system`, `wireframe`, `brand-guidelines`, `canvas-design`, `logo-design`, `theme-factory`, `ant-design docs`, `brand-guidelines`), 1 MCP server (`antd`), no hooks.

**Key innovation:** The `wireframe` skill generates self-contained HTML files with CDN-loaded React and Ant Design 5, supporting dual rendering modes (structural grayscale for layout debate and themed Reagent colors for design review). This allows rapid prototyping without touching the production codebase.

**Design system integration:** The `brand-guidelines` skill (Reagent theme) provides the complete visual identity including the pH-spectrum severity color system. The `antd-design-system` skill layers Ant Design's official patterns on top, with Litmus-specific overrides for colors, fonts, and spacing. The `antd` MCP server provides live component documentation lookup.

**Lesson:** A comprehensive skill-based approach without hooks works well for projects where the primary concern is design consistency and the team is small enough that conversational enforcement is sufficient. As teams scale, the Synapse pattern of adding hooks becomes necessary.

### Case Study 2: Synapse — Full-Stack Enforcement

Synapse is a management plane for Envoy AI Gateway deployments, built with Go (backend), React/TypeScript (frontend), Kubernetes CRDs, and Helm charts. Its Claude Code configuration covers the full stack from infrastructure to UI.

**Configuration:** 6 skills (`brand-guidelines`, `design-review`, `kanban`, `mycelium`, `prd`, `canvas-design`), 2 hooks (UserPromptSubmit for Mycelium MCP awareness, PostToolUse for frontend compliance), 1 MCP server (Mycelium), comprehensive CLAUDE.md with module routing.

**Key innovation:** The PostToolUse hook on `Write|Edit` detects frontend component/page modifications and automatically injects a design-review reminder. The `design-review` skill then provides an explicit compliance checklist covering centralized color files, approved component patterns, spacing conventions, and Storybook story requirements. This creates a closed enforcement loop.

**Process integration:** The `kanban` skill manages GitHub Projects with structured issue templates requiring Summary, Context (with real file paths), Acceptance Criteria (testable), Technical Approach, and Dependencies. The PRD skill creates scaled product requirements documents with a four-phase workflow (silent exploration, discovery questions, targeted deep-dive, writing with self-review).

**Lesson:** Full-stack projects benefit from the hook-skill combination pattern where hooks provide lightweight enforcement and skills provide deep knowledge. The CLAUDE.md module routing map is essential for directing Claude to the right domain-specific context in complex architectures.

---

## 15. Anti-Patterns and Failure Modes

Based on the research and production experience, these are the most common failure modes to avoid when configuring Claude Code for agentic coding workflows.

| Anti-Pattern | Why It Fails | Recommended Fix |
|--------------|--------------|-----------------|
| Bloated CLAUDE.md (500+ lines) | Context pressure causes Claude to ignore rules buried in long documents | Prune to 100–200 lines; move domain knowledge to skills with progressive disclosure |
| Advisory enforcement for critical rules | CLAUDE.md instructions can be ignored; polite requests don't match exit code 2 | Promote critical rules to blocking hooks (PreToolUse with exit code 2) |
| No verification step | Without tests or screenshots, Claude has no feedback loop to catch its own mistakes | Always include tests, expected outputs, or visual verification in workflows |
| Monolithic skills | Loading an 800-line skill wastes context tokens on irrelevant content | Use progressive disclosure: SKILL.md entry point + `reference/` subdirectory |
| Sequential review when parallel is possible | Running security, style, and coverage checks sequentially takes 4–6x longer | Define independent review subagents and run them in parallel |
| No context management | Main conversation fills with investigation results, degrading performance | Delegate investigation to subagents; use `/clear` between unrelated tasks |
| Hardcoded values in frontend | Design tokens drift when hex colors and pixel values are scattered across files | `brand-guidelines` skill + design-review hook enforcing centralized CSS variables |
| No issue tracking integration | Work starts without specification; scope creep and rework follow | `kanban` skill with structured issue templates; CLAUDE.md rule requiring issue before work |

### The Maturity Trap

The most subtle failure mode is premature automation. Teams that jump directly to complex hook configurations without first understanding their workflows through conversational use often build the wrong enforcement. The recommended progression (conversational, then CLAUDE.md, then hooks) ensures that automation encodes patterns that actually work, not assumptions about what should work.

Conversely, teams that never graduate from conversational enforcement miss the reliability benefits of deterministic hooks. The right pace depends on your team's size and the stability of your workflows.

---

## 16. Sources and References

### Official Anthropic Documentation

- Claude Code Skill Authoring Best Practices — platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices
- Claude Code Hooks Reference — code.claude.com/docs/en/hooks
- Claude Code Subagents Documentation — code.claude.com/docs/en/sub-agents
- Claude Code Best Practices — code.claude.com/docs/en/best-practices
- Claude Code Skills Guide — code.claude.com/docs/en/skills
- Build with Claude — anthropic.com/learn/build-with-claude

### Academic and Peer-Reviewed Research

- Intuition to Evidence: Measuring AI's True Impact on Developer Productivity — arxiv.org/pdf/2509.19708
- Towards Verifiably Safe Tool Use for LLM Agents — arxiv.org/abs/2601.08012
- Understanding Software Engineering Agents Through the Lens of Traceability — arxiv.org/abs/2506.08311
- Evaluation and Benchmarking of LLM Agents: A Survey — arxiv.org/html/2507.21504v1
- Quality Assurance of LLM-generated Code: Non-Functional Quality — arxiv.org/html/2511.10271v1
- Human-AI Synergy in Agentic Code Review — arxiv.org/abs/2603.15911

### Industry Research and Reports

- Does GitHub Copilot Improve Code Quality? — github.blog/news-insights/research
- Measuring the Impact of Early-2025 AI on Experienced Open-Source Developers — METR, metr.org
- Demystifying Evals for AI Agents — Anthropic Engineering, anthropic.com/engineering
- AlphaCode 2 Technical Report — Google DeepMind, storage.googleapis.com/deepmind-media
- State of AI vs. Human Code Generation Report — CodeRabbit, coderabbit.ai/blog
- Agentic AI Coding: Best Practice Patterns for Speed with Quality — CodeScene, codescene.com/blog
- Guardrails for Generative AI: Securing Developer Workflows — Microsoft, techcommunity.microsoft.com
- Harness Engineering for Coding Agents — Martin Fowler, martinfowler.com/articles
- Not All AI Agent Use Cases Are Created Equal — Salesforce, salesforce.com/blog
- AI Agents and Deterministic Workflows: A Spectrum — deepset, deepset.ai/blog
