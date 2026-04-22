---
name: infrastructure
description: "IaC patterns, Terraform, Helm, CI/CD, and secret management"
---

# Infrastructure Skill

Pragmatic infrastructure-as-code: safe, repeatable, and auditable deployments.

## Safety Rules

**Before Any Infrastructure Change:**

1. **Plan First:** Always run `terraform plan` and review output
2. **No Force Apply:** Never use `--force` unless explicitly authorized
3. **Backup Critical State:** Commit `.tfstate` to version control (encrypted) or use remote state
4. **Test in Dev:** Apply changes to development environment first
5. **Get Approval:** Major infrastructure changes need review before apply

## Terraform Conventions

**Project Structure:**
```
terraform/
├── main.tf           # Primary resource definitions
├── variables.tf      # Input variables
├── outputs.tf        # Output values
├── terraform.tfvars  # Environment-specific values
├── modules/
│   ├── vpc/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── database/
│       ├── main.tf
│       └── variables.tf
└── environments/
    ├── dev/
    │   ├── terraform.tfvars
    │   └── backend.tf
    └── prod/
        ├── terraform.tfvars
        └── backend.tf
```

**Module Usage:**

```hcl
# main.tf
module "vpc" {
  source = "./modules/vpc"
  
  cidr_block = var.vpc_cidr
  name       = var.environment
  
  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

output "vpc_id" {
  value = module.vpc.vpc_id
}
```

**Variable Naming:**
```hcl
variable "environment" {
  type        = string
  description = "Environment: dev, staging, prod"
  default     = "dev"
}

variable "instance_count" {
  type        = number
  description = "Number of instances to create"
  default     = 1
  
  validation {
    condition     = var.instance_count > 0 && var.instance_count < 20
    error_message = "Instance count must be between 1 and 20."
  }
}
```

**State Management:**
```hcl
# backend.tf
terraform {
  backend "s3" {
    bucket         = "my-terraform-state"
    key            = "{{ENVIRONMENT}}/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-locks"
  }
}
```

## Helm Chart Patterns

**Chart Structure:**
```
charts/
├── {{CHART_NAME}}/
│   ├── Chart.yaml
│   ├── values.yaml       # Default values
│   ├── values-dev.yaml   # Dev overrides
│   ├── values-prod.yaml  # Prod overrides
│   └── templates/
│       ├── deployment.yaml
│       ├── service.yaml
│       ├── configmap.yaml
│       └── secret.yaml
```

**Values File Structure:**
```yaml
# values.yaml
replicaCount: 1

image:
  repository: {{REGISTRY}}/my-app
  tag: "1.0.0"
  pullPolicy: IfNotPresent

resources:
  limits:
    cpu: 500m
    memory: 256Mi
  requests:
    cpu: 250m
    memory: 128Mi

config:
  environment: dev
  logLevel: info
  
env:
  - name: DATABASE_URL
    valueFrom:
      secretKeyRef:
        name: db-credentials
        key: url
```

**Template Conventions:**
```yaml
# templates/deployment.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{ include "chart.fullname" . }}
  labels:
    {{- include "chart.labels" . | nindent 4 }}
spec:
  replicas: {{ .Values.replicaCount }}
  template:
    metadata:
      labels:
        {{- include "chart.selectorLabels" . | nindent 8 }}
    spec:
      containers:
      - name: {{ .Chart.Name }}
        image: "{{ .Values.image.repository }}:{{ .Values.image.tag }}"
        env:
          {{- toYaml .Values.env | nindent 12 }}
        resources:
          {{- toYaml .Values.resources | nindent 12 }}
```

**Install/Upgrade:**
```bash
# Deploy to dev
helm upgrade --install my-app ./charts/my-app -f values-dev.yaml -n dev

# Deploy to prod with values override
helm upgrade --install my-app ./charts/my-app \
  -f values-prod.yaml \
  --set image.tag=1.2.3 \
  -n prod

# Rollback if needed
helm rollback my-app 3 -n prod
```

## CI/CD Pipeline Stages

**Standard Workflow:**

```
Code Push
  ↓
Lint (check syntax)
  ↓
Test (unit + integration)
  ↓
Build (create artifact)
  ↓
Security Scan (SAST, dependency check)
  ↓
Deploy to Dev (auto)
  ↓
Integration Test
  ↓
Deploy to Staging (manual approval)
  ↓
Smoke Test
  ↓
Deploy to Prod (manual approval + plan review)
```

**Pipeline File Example (.github/workflows):**

```yaml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  lint:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - run: terraform fmt -check
      - run: terraform validate

  plan:
    runs-on: ubuntu-latest
    needs: lint
    steps:
      - uses: actions/checkout@v3
      - run: terraform plan -out=plan.tfplan
      - uses: actions/upload-artifact@v3
        with:
          name: plan
          path: plan.tfplan

  apply:
    runs-on: ubuntu-latest
    needs: plan
    if: github.ref == 'refs/heads/main'
    environment: production
    steps:
      - uses: actions/checkout@v3
      - uses: actions/download-artifact@v3
        with:
          name: plan
      - run: terraform apply plan.tfplan
```

## Secret Management

**Never Commit Secrets:**
```
❌ NEVER:
- API keys in .tfvars
- Passwords in Helm values.yaml
- Database credentials in code

✓ ALWAYS:
- Use Vault for dynamic secrets
- Use AWS Secrets Manager / GCP Secret Manager
- Use Kubernetes Secrets for container environment variables
- Reference secrets by name, not inline
```

**Vault Integration Example:**

```hcl
# main.tf
data "vault_generic_secret" "db_creds" {
  path = "secret/data/prod/database"
}

resource "aws_db_instance" "main" {
  master_username = data.vault_generic_secret.db_creds.data["username"]
  master_password = data.vault_generic_secret.db_creds.data["password"]
  
  skip_final_snapshot = false
}
```

**Kubernetes Secret Reference:**

```yaml
# helm values-prod.yaml
env:
  - name: DATABASE_PASSWORD
    valueFrom:
      secretKeyRef:
        name: app-secrets
        key: db-password
```

**CI/CD Secret Handling:**

```yaml
# .github/workflows/deploy.yml
jobs:
  deploy:
    runs-on: ubuntu-latest
    environment: production
    steps:
      - uses: actions/checkout@v3
      - env:
          VAULT_ADDR: ${{ secrets.VAULT_ADDR }}
          VAULT_TOKEN: ${{ secrets.VAULT_TOKEN }}
        run: |
          terraform apply -auto-approve
          # VAULT_TOKEN never logged, VAULT_ADDR visible but safe
```

## Change Verification

**Before Applying Terraform:**

```bash
# Review plan thoroughly
terraform plan -out=tfplan

# Check for:
# - Unexpected resource creations (typos)
# - Unintended deletions (resources being removed)
# - In-place vs. replace updates
# - Data loss (e.g., DB deletion)

# Require approval
# - Staging changes only
# - Production requires explicit review
```

**After Applying:**

```bash
# Verify state matches reality
terraform state list
terraform state show <resource>

# Smoke test critical functionality
curl https://api.example.com/health
```

## Best Practices

1. **DRY:** Use modules to reduce duplication
2. **Immutable:** Use tags/versions, don't edit running resources
3. **Consistent:** Use same naming across environments
4. **Documented:** Comment non-obvious Terraform logic
5. **Tested:** Test modules in dev before prod
6. **Auditable:** Enable CloudTrail/audit logs for all changes
7. **Rolled Back:** Always have a rollback plan

## Common Tasks

| Task | Command |
|------|---------|
| Initialize Terraform | `terraform init` |
| Plan changes | `terraform plan -out=plan` |
| Apply changes | `terraform apply plan` |
| Rollback | Revert code, re-apply |
| Import existing resource | `terraform import aws_instance.web i-1234567890abcdef0` |
| Destroy (DEV ONLY) | `terraform destroy` |

## Integration Notes

- **Link to AGENTS.md:** Document infrastructure changes and related code
- **PR Review:** Require review of terraform plan output
- **Disaster Recovery:** Test rollback process quarterly
- **Cost Monitoring:** Set up alerts for unexpected infrastructure costs
