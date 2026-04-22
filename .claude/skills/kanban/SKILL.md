---
name: kanban
description: "GitHub project board management: create, list, move, update, and close issues"
---

# Kanban Skill

Structured issue management using GitHub project board for task tracking, prioritization, and team alignment.

## Operations

### Create Issue

```
/kanban create "Implement user authentication" P0 M
```

**Syntax:** `/kanban create "<title>" [PRIORITY] [SIZE]`

**Priority:**
- `P0` — Critical (blocking, production down, major feature)
- `P1` — High (feature, bug affecting users, weeks of work)
- `P2` — Medium (nice-to-have, can be deferred, lower urgency)

**Size:**
- `XS` — <1 hour (small bug fix, doc update)
- `S` — 1-2 hours (simple feature, test)
- `M` — 4-8 hours (moderate feature, multiple files)
- `L` — 1-3 days (complex feature, significant refactor)
- `XL` — 3+ days (major feature, major refactor)

### List Issues

```
/kanban list [FILTER]
```

**Filters:**
- `open` — Only open issues
- `my` — Issues assigned to you
- `backlog` — In Backlog column
- `in-progress` — In In Progress column
- `p0` — Priority 0 only
- `p1` — Priority 1 only
- `no-assignee` — Unassigned issues

### Move Issue

```
/kanban move #42 "Ready for Review"
```

**Valid Columns:**
- Backlog
- Ready for Review
- In Progress
- Done

### Update Issue

```
/kanban update #42 --assign @me
/kanban update #42 --priority P0
/kanban update #42 --size L
/kanban update #42 --label bug
```

### Close Issue

```
/kanban close #42
```

Moves issue to Done column and closes it on GitHub.

## Issue Template

Use this structure for all issues. Template file at `kanban/issue-template.md`.

### Format

```markdown
# {{TITLE}}

## Summary
{{BRIEF_DESCRIPTION}} (1-2 sentences)

## Context
- **Related files:** {{FILE_PATHS}}
- **Background:** {{WHY_THIS_MATTERS}}
- **Affected systems:** {{COMPONENTS}}

## Acceptance Criteria
- [ ] Criterion 1
- [ ] Criterion 2
- [ ] Criterion 3

## Technical Approach
{{HOW_TO_BUILD_IT}}

### Breaking Down Work
If size is L or XL, break into sub-tasks:
- [ ] Phase 1: {{DESCRIPTION}}
- [ ] Phase 2: {{DESCRIPTION}}
- [ ] Phase 3: {{DESCRIPTION}}

## Dependencies
{{OTHER_ISSUES_OR_WORK_BLOCKING_THIS}}

## Out of Scope
{{THINGS_WE_ARE_NOT_DOING}}
```

## Usage Patterns

| Task | Command | Example | Outcome |
|------|---------|---------|---------|
| Create feature | `/kanban create` | `/kanban create "Add dark mode toggle" P1 M` | New issue in Backlog |
| Estimate quickly | `/kanban create` | `/kanban create "Fix typo in README" P2 XS` | Quick fix, high priority |
| Start work | `/kanban move` | `/kanban move #42 "In Progress" && /kanban update #42 --assign @me` | Assign to self, move to In Progress |
| Request review | `/kanban move` | `/kanban move #42 "Ready for Review"` | Signal work is ready |
| Finish work | `/kanban close` | `/kanban close #42` | Close issue, move to Done |
| Reassign | `/kanban update` | `/kanban update #42 --assign @alice` | Change assignee |
| Bump priority | `/kanban update` | `/kanban update #42 --priority P0` | Escalate urgency |

## Column Workflow

**Backlog**
- Issues waiting to start
- Prioritized (P0 at top)
- Estimated (size assigned)

→ When ready to work

**In Progress**
- Actively being worked on
- Assigned to a person
- Target: move out within a few days

→ When code is ready for review

**Ready for Review**
- Code complete, PR open
- Waiting for code review or feedback
- Target: merge within 1 day

→ When approved and merged

**Done**
- PR merged
- Feature deployed or bug fixed
- Issue auto-closed

## Issue Checklist

Before marking an issue ready for review:

- [ ] Description is clear and complete
- [ ] Acceptance criteria are met
- [ ] Code is tested (unit + integration)
- [ ] Code style follows project conventions
- [ ] No console errors or warnings
- [ ] Performance impact assessed (if applicable)
- [ ] Documentation updated (README, AGENTS.md)
- [ ] No hardcoded values (env vars, feature flags)
- [ ] Related AGENTS.md files updated
- [ ] PR linked to issue

## Customization Notes

**Update Project ID:**
Edit the kanban skill configuration to point to your GitHub project:
```
PROJECT_ID = "{{YOUR_PROJECT_NUMBER}}"  # From github.com/orgs/{{ORG}}/projects/{{NUMBER}}
```

**Update Field Mappings:**
If your project uses different field names/values:
- Priorities: Update P0, P1, P2 mappings
- Sizes: Update XS, S, M, L, XL mappings
- Columns: Update column names to match your board

**Example Customization:**
```
# If using numerical priority (1, 2, 3)
PRIORITY_MAP = { "P0": 1, "P1": 2, "P2": 3 }

# If using different column names
COLUMNS = ["Todo", "Doing", "Review", "Closed"]
```

## Team Practices

**Daily Standup:**
```bash
/kanban list in-progress --my
# Review what's in progress
# Update status
# Move completed items to Done
```

**Sprint Planning:**
```bash
/kanban list backlog --p0
/kanban list backlog --p1
# Estimate and size issues
# Assign team members
```

**Retrospective:**
```bash
/kanban list done --week
# Review completed work
# Discuss what went well/poorly
```

## Linking Issues

In pull request or commit message:

```
Closes #42
Fixes #42
Resolves #42
Related to #42 (doesn't auto-close)
```

## Viewing the Board

Open your GitHub project board directly:
```
https://github.com/orgs/{{ORG}}/projects/{{PROJECT_NUMBER}}
```

Or use GitHub CLI:
```bash
gh project view {{PROJECT_NUMBER}} --owner {{ORG}}
```

## References

- **Issue template:** `kanban/issue-template.md`
- **GitHub Projects:** https://docs.github.com/en/issues/planning-and-tracking-with-projects
- **Synapse project board:** https://github.com/users/johnlanda/projects/2
