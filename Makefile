# Makefile — Agentic Coding Starter Kit
# Project make targets for build, test, lint, and validation

.DEFAULT_GOAL := help

## ── Build ──

.PHONY: build
build: ## Build all binaries
	@echo "TODO: Add your build command (e.g., go build ./... or npm run build)"

.PHONY: build-frontend
build-frontend: ## Build frontend
	cd frontend && npm run build

.PHONY: build-backend
build-backend: ## Build backend
	@echo "TODO: Add your backend build command"

## ── Test ──

.PHONY: test
test: ## Run unit tests
	@echo "TODO: Add your test command (e.g., go test ./... or npm test)"

.PHONY: test-integration
test-integration: ## Run integration tests
	@echo "TODO: Add your integration test command"

## ── Lint & Validate ──

.PHONY: lint
lint: ## Run linters
	@echo "TODO: Add your lint command (e.g., golangci-lint run ./... or npm run lint)"

.PHONY: typecheck
typecheck: ## Run type checking
	cd frontend && npx tsc --noEmit

## ── Code Generation ──

.PHONY: generate
generate: ## Generate code (CRDs, proto, etc.)
	@echo "TODO: Add your code generation command"

.PHONY: gen-check
gen-check: generate ## Verify generated code is up-to-date
	@if [ -n "$$(git diff --name-only)" ]; then \
		echo "ERROR: Generated code is out of date. Run 'make generate' and commit."; \
		git diff --stat; \
		exit 1; \
	fi
	@echo "Generated code is up-to-date."

## ── Documentation Validation ──

.PHONY: check-agents-docs
check-agents-docs: ## Verify AGENTS.md file indexes are up-to-date
	tools/hack/check-agents-docs.sh

.PHONY: check-design
check-design: ## Verify no hardcoded hex colors in frontend
	tools/hack/check-design.sh

## ── Frontend Dev ──

.PHONY: dev
dev: ## Start frontend dev server
	cd frontend && npm run dev

.PHONY: storybook
storybook: ## Start Storybook
	cd frontend && npm run storybook

## ── Full Validation ──

.PHONY: validate
validate: lint typecheck test check-agents-docs check-design ## Run all validations
	@echo "All validations passed."

## ── Help ──

.PHONY: help
help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'
