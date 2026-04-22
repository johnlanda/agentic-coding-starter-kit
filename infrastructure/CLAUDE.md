# CLAUDE.md — Infrastructure

## IaC Tool

- **Primary Tool:** {{IAC_TOOL}} (e.g., Terraform, Helm, CloudFormation)
- **State Management:** TODO: How state is stored and secured
- **Environment Strategy:** TODO: Dev, staging, production setup

## Safety Rules

**Hard rule:** Never apply infrastructure changes without:
1. Reviewing the plan (`terraform plan` / `helm diff` / equivalent)
2. Understanding all resource changes
3. Getting approval from a team member for production changes

**Prohibited:**
- Applying infrastructure changes directly in production without planning
- Committing sensitive values (API keys, certificates) to version control
- Modifying security groups, firewall rules, or IAM policies without documentation

## Commands

| Command | Purpose |
|---------|---------|
| `make plan` | Preview infrastructure changes |
| `make apply` | Apply approved changes |
| `make destroy` | Tear down environment |
| `make validate` | Validate syntax and configuration |
| `make fmt` | Format IaC files |

## Key Directories

```
infra/
├── {{IAC_TOOL}}/               # Infrastructure code
│   ├── modules/                # Reusable infrastructure modules
│   └── environments/           # Environment-specific configs
├── scripts/                    # Helper automation scripts
└── docs/                       # Infrastructure documentation
```

## Secrets Management

- **Tool:** TODO: Vault, AWS Secrets Manager, etc.
- **Rotation Policy:** TODO: How often secrets are rotated
- **Access Control:** TODO: Who can view/modify secrets

## Before Deploying

1. Run plan and review all changes
2. Ensure variables are correctly set for the target environment
3. Verify backup/rollback strategy
4. Document any manual steps in AGENTS.md
