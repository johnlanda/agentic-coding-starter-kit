---
name: prd
description: "Product requirements documents: explore, discover, and document product decisions"
---

# PRD Skill

Create comprehensive Product Requirements Documents that guide implementation and align stakeholders.

## Operations

### Create PRD

```
/prd create "user-authentication"
```

**Syntax:** `/prd create "{{SLUG}}" [SIZE]`

**Size (determines sections included):**
- `XS` — Minimal (problem, solution, scope)
- `S` — Small (add: success metrics, timeline)
- `M` — Medium (add: user stories, detailed spec)
- `L` — Large (add: design mockups, risk analysis)
- `XL` — Full (all sections, phased approach, dependencies)

### List PRDs

```
/prd list [STATUS]
```

**Status:**
- `draft` — In progress, not finalized
- `review` — Ready for stakeholder review
- `approved` — Signed off, ready to build
- `active` — Currently being built
- `closed` — Shipped/cancelled

### Update PRD

```
/prd update "user-authentication" --status approved
/prd update "user-authentication" --add-section "Implementation Timeline"
```

### View PRD

```
/prd view "user-authentication"
```

## Creation Workflow

PRDs are created through a structured conversation. Each phase builds on the previous.

### Phase 1: Silent Exploration (You thinking alone)

Before starting, explore:
- What problem are we solving?
- Who is affected?
- Why is this the right time?
- What success looks like

*Don't pressure yourself to have all answers. Write down hunches and questions.*

### Phase 2: Discovery Questions

Claude asks clarifying questions:
- User persona details
- Current pain points
- Desired outcomes
- Constraints and timeline
- Competitive analysis

*Answer conversationally. Be specific, avoid vague answers.*

### Phase 3: Targeted Deep-Dive

Claude explores specific areas:
- Technical feasibility
- Resource requirements
- Risk mitigation
- Integration points
- Success metrics

*Collaborate on tradeoffs and priorities.*

### Phase 4: Write with Self-Review

Claude writes the PRD and:
- Reviews for completeness and clarity
- Flags assumptions or risks
- Suggests refinements
- Formats for stakeholder sharing

*You review and approve before publishing.*

## PRD Size Scaling

**XS (Quick Decision)**
- Problem statement
- Proposed solution
- Scope (in/out)
- Estimated effort

Use for: Bug fixes, small features, urgent decisions

**S (Simple Feature)**
- Add: Success metrics
- Add: Timeline estimate
- Add: Assumptions

Use for: Small feature, 1-2 week effort, minimal dependencies

**M (Medium Feature)**
- Add: User stories
- Add: Feature specification
- Add: Design considerations
- Add: Rollout plan

Use for: Feature, 3-6 weeks, cross-team impact

**L (Large Feature)**
- Add: Design mockups/wireframes
- Add: Risk analysis
- Add: Mitigation strategies
- Add: Detailed timeline
- Add: Resource plan

Use for: Major feature, 6+ weeks, significant architecture change

**XL (Complex Initiative)**
- All above, plus:
- Phased approach (Phase 1, 2, 3)
- Detailed dependencies
- Stakeholder sign-off
- Ongoing success metrics

Use for: Platform change, multiple quarter effort, org-wide impact

## PRD Template

See `prd/template.md` for complete structure.

**Frontmatter:**
```yaml
---
title: {{TITLE}}
slug: {{SLUG}}
status: draft
size: M
author: {{YOUR_NAME}}
created: {{DATE}}
last_updated: {{DATE}}
stakeholders:
  - Product Manager
  - Engineering Lead
  - Design Lead
---
```

**Typical Sections (M size):**
1. Problem & Context
2. Desired Outcome
3. Proposed Solution
4. User Stories
5. Feature Specification
6. Success Metrics
7. Timeline & Milestones
8. Scope (In/Out)
9. Assumptions & Dependencies
10. Open Questions

## Usage Patterns

| Scenario | Size | Command |
|----------|------|---------|
| Urgent bug fix | XS | `/prd create "fix-login-typo" XS` |
| New API endpoint | S | `/prd create "users-export-endpoint" S` |
| Dashboard redesign | M | `/prd create "new-analytics-dashboard" M` |
| Billing system | L | `/prd create "stripe-integration" L` |
| Mobile app | XL | `/prd create "native-mobile-app" XL` |

## Writing Process

### 1. Start the PRD

```
/prd create "user-authentication"
```

Claude begins with discovery questions.

### 2. Answer Questions Thoughtfully

Be specific:
- ✓ "Users struggle to remember passwords; we see 40% failed logins"
- ✗ "Users can't log in"

Explain tradeoffs:
- ✓ "Email + password for simplicity; SSO later if user research shows demand"
- ✗ "Email + password is standard"

### 3. Collaborate on Details

Refine:
- Success metrics (are they measurable?)
- Timeline (is it realistic?)
- Scope (can we cut anything?)
- Risks (what could go wrong?)

### 4. Review Draft

Claude presents draft. You review:
- Does it capture the vision?
- Are there gaps?
- Any assumptions you disagree with?

### 5. Finalize & Share

Mark as approved when ready:
```
/prd update "user-authentication" --status approved
```

Share with team for implementation.

## Key Sections Explained

**Problem & Context**
- What's broken or missing?
- How does it affect users/business?
- Why now?

**Desired Outcome**
- What should change?
- How will success feel?
- What's the win?

**Proposed Solution**
- High-level approach
- Why this approach over alternatives
- Major technical/product decisions

**User Stories**
Format: "As a {{WHO}}, I want {{WHAT}}, so that {{WHY}}"

Examples:
- "As a user, I want to reset my password via email, so I can regain access if I forget it"
- "As an admin, I want to track login attempts, so I can detect suspicious activity"

**Feature Specification**
- Detailed behavior (happy path, edge cases)
- UI/UX approach
- API contracts (if applicable)
- Data model changes

**Success Metrics**
- Measurable outcomes (not feelings)
- Current baseline
- Target improvement
- Measurement method

Examples:
- "Reduce failed login rate from 40% to <5%"
- "Improve time-to-password-reset from 5 min to <2 min"

**Assumptions & Dependencies**
- What are we assuming?
- What else must be true?
- What blocks this work?

**Timeline & Milestones**
- Phase breakdown (if L/XL)
- Duration estimates
- Critical path
- Go-live criteria

## Examples

**XS: Bug Fix PRD**
```
## Problem
Users see a typo in the Settings page: "Peronsal Info" instead of "Personal Info"

## Solution
Correct typo in frontend code

## Effort
<1 hour

## Risk
None
```

**M: Feature PRD**
Title: Dark Mode Toggle

- Problem: Users with visual sensitivity struggle in bright light
- Solution: Add theme toggle, persist preference
- Success: 30% dark mode adoption within 2 weeks
- Timeline: 1 week (design + implementation)

## Review Checklist

Before marking approved:

- [ ] Problem is clearly stated
- [ ] Solution is justified
- [ ] Success metrics are measurable
- [ ] Timeline is realistic
- [ ] Assumptions are documented
- [ ] Open questions answered
- [ ] No critical unknowns
- [ ] Team understands scope
- [ ] Risks identified and mitigated
- [ ] Stakeholders aligned

## References

- **PRD template:** `prd/template.md`
- **Issue creation:** `/kanban create` links to PRD
- **Design references:** Link to wireframes in Wireframe skill
- **API contracts:** Link to API Design skill if applicable
