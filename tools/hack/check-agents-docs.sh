#!/usr/bin/env bash
# check-agents-docs.sh — Verify that all source files appear in their AGENTS.md file index.
#
# Usage: ./tools/hack/check-agents-docs.sh
#
# This script checks that every source file in a module directory is listed
# in the corresponding AGENTS.md. It helps prevent documentation drift.
#
# Configure the MAPPINGS array below to match your project structure.

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

# ── Configuration ──
# Format: "AGENTS_MD_PATH:DIR1,DIR2,..."
# Each entry maps an AGENTS.md file to the directories it should cover.
MAPPINGS=(
  "frontend/AGENTS.md:frontend/src"
  "backend/AGENTS.md:backend"
  "backend/api/AGENTS.md:backend/api"
  # Add more mappings as your project grows
)

# File extensions to check (adjust for your stack)
EXTENSIONS="go|ts|tsx|py|rs"

# Patterns to exclude (generated files, tests, etc.)
EXCLUDE_PATTERN="(node_modules|dist|build|\.test\.|\.spec\.|\.stories\.|__pycache__|zz_generated)"

MISSING=0

for mapping in "${MAPPINGS[@]}"; do
  IFS=':' read -r agents_md dirs <<< "$mapping"

  if [[ ! -f "$agents_md" ]]; then
    echo -e "${RED}MISSING${NC}: $agents_md does not exist"
    MISSING=$((MISSING + 1))
    continue
  fi

  IFS=',' read -ra dir_array <<< "$dirs"
  for dir in "${dir_array[@]}"; do
    if [[ ! -d "$dir" ]]; then
      continue
    fi

    while IFS= read -r -d '' file; do
      basename=$(basename "$file")

      # Skip excluded patterns
      if echo "$file" | grep -qE "$EXCLUDE_PATTERN"; then
        continue
      fi

      if ! grep -q "$basename" "$agents_md"; then
        echo -e "${RED}MISSING${NC}: $file not found in $agents_md"
        MISSING=$((MISSING + 1))
      fi
    done < <(find "$dir" -maxdepth 2 -type f -regextype posix-extended -regex ".*\.($EXTENSIONS)$" -print0 2>/dev/null)
  done
done

if [[ $MISSING -gt 0 ]]; then
  echo ""
  echo -e "${RED}Found $MISSING files missing from AGENTS.md indexes.${NC}"
  echo "Update the relevant AGENTS.md file(s) to include these files."
  exit 1
else
  echo -e "${GREEN}All source files are documented in AGENTS.md indexes.${NC}"
  exit 0
fi
