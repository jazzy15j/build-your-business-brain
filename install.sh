#!/bin/bash

# Build Your Business Brain with Claude
# Installation script — Mac / Linux / WSL
# By Jasmine — JDesigns Strategist LLC

set -e

REPO_URL="https://raw.githubusercontent.com/jazzy15j/build-your-business-brain/main"
COMMANDS_DIR=".claude/commands"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Build Your Business Brain with Claude"
echo "  by Jasmine — JDesigns Strategist LLC"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Installing workshop commands..."
echo ""

mkdir -p "$COMMANDS_DIR"

COMMANDS=("start" "setup" "prompts" "test" "done" "update" "help")

for cmd in "${COMMANDS[@]}"; do
  echo "  → Installing /brain-${cmd}..."
  curl -fsSL "$REPO_URL/.claude/commands/brain-${cmd}.md" -o "$COMMANDS_DIR/brain-${cmd}.md"
done

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  ✓  Installation complete!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "  Next steps:"
echo ""
echo "  1. Launch Claude Code:   claude"
echo "  2. Start the workshop:   /brain-start"
echo ""
echo "  The workshop takes about 30 minutes."
echo "  Your Business Brain will be ready when you're done."
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
