#!/usr/bin/env bash
set -euo pipefail

# Full headless exploration pipeline
# Usage: bash scripts/explore.sh [--with-build]
#
# Chains: /research → /explore → /plan → optional /run-phase P0

RED='\033[0;31m'
GREEN='\033[0;32m'
DIM='\033[2m'
BOLD='\033[1m'
RESET='\033[0m'

WITH_BUILD=false
if [[ "${1:-}" == "--with-build" ]]; then
  WITH_BUILD=true
fi

if ! command -v claude >/dev/null 2>&1; then
  echo -e "${RED}claude CLI not found. Install Claude Code first.${RESET}"
  exit 1
fi

echo -e "${BOLD}Starting full exploration pipeline...${RESET}"
echo ""

# Step 1: Research
echo -e "${GREEN}[1/3] Running /research...${RESET}"
claude -p "/research" --allowedTools "Bash(bd:*)" "Bash(git:*)" "Read" "Write" "Edit" "Glob" "Grep" "WebSearch" "WebFetch"
echo -e "${DIM}  → docs/research.md${RESET}"
echo ""

# Step 2: Explore (orchestrates all 5 perspectives)
echo -e "${GREEN}[2/3] Running /explore...${RESET}"
claude -p "/explore" --allowedTools "Bash(bd:*)" "Bash(git:*)" "Read" "Write" "Edit" "Glob" "Grep" "WebSearch" "WebFetch" "Skill"
echo -e "${DIM}  → docs/perspectives/*.md + docs/synthesis.md${RESET}"
echo ""

# Step 3: Plan
echo -e "${GREEN}[3/3] Running /plan...${RESET}"
claude -p "/plan" --allowedTools "Bash(bd:*)" "Bash(git:*)" "Read" "Write" "Edit" "Glob" "Grep"
echo -e "${DIM}  → docs/plan.md + beads tasks${RESET}"
echo ""

# Optional: Build P0
if [[ "$WITH_BUILD" == true ]]; then
  echo -e "${GREEN}[bonus] Running /run-phase P0...${RESET}"
  claude -p "/run-phase P0" --allowedTools "Bash(bd:*)" "Bash(git:*)" "Read" "Write" "Edit" "Glob" "Grep" "Bash(npm:*)" "Bash(npx:*)" "Bash(node:*)" "Bash(python:*)"
  echo ""
fi

echo -e "${BOLD}${GREEN}Exploration complete!${RESET}"
echo ""
echo -e "  ${DIM}Read the synthesis:${RESET}  cat docs/synthesis.md"
echo -e "  ${DIM}See the plan:${RESET}        cat docs/plan.md"
echo -e "  ${DIM}Check tasks:${RESET}         bd ready"
