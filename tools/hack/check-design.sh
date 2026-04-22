#!/usr/bin/env bash
# check-design.sh — Verify no hardcoded hex colors in frontend components/pages.
#
# Usage: ./tools/hack/check-design.sh

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Directories to check
DIRS="frontend/src/components frontend/src/pages"

# Files that ARE allowed to contain hex colors (centralized color definitions)
ALLOWLIST=(
  "frontend/src/index.css"
  "frontend/src/lib/status-colors.ts"
  "frontend/src/lib/theme.ts"
  "frontend/src/lib/chart-theme.ts"
  # Add your centralized color files here
)

# Build grep exclude pattern from allowlist
EXCLUDE_ARGS=""
for f in "${ALLOWLIST[@]}"; do
  EXCLUDE_ARGS="$EXCLUDE_ARGS --exclude=$(basename "$f")"
done

VIOLATIONS=0

for dir in $DIRS; do
  if [[ ! -d "$dir" ]]; then
    continue
  fi

  # Search for hex color patterns: #RGB, #RRGGBB, #RRGGBBAA
  # Exclude CSS variable references and common non-color hex (like scrollbar styles)
  while IFS= read -r line; do
    echo -e "${RED}VIOLATION${NC}: $line"
    VIOLATIONS=$((VIOLATIONS + 1))
  done < <(grep -rn $EXCLUDE_ARGS -E '#[0-9a-fA-F]{3,8}\b' "$dir" \
    --include="*.tsx" --include="*.ts" --include="*.jsx" --include="*.js" \
    2>/dev/null | grep -v 'var(--' | grep -v '// allowlist' || true)
done

if [[ $VIOLATIONS -gt 0 ]]; then
  echo ""
  echo -e "${RED}Found $VIOLATIONS hardcoded color(s).${NC}"
  echo -e "${YELLOW}Use CSS variables (var(--color-name)) or the status-colors utility instead.${NC}"
  exit 1
else
  echo -e "${GREEN}No hardcoded colors found. Design system compliance verified.${NC}"
  exit 0
fi
