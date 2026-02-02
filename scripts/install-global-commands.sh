#!/bin/bash
# Install global Claude Code commands to ~/.claude/commands/

echo "🚀 Installing global Claude Code commands..."
echo ""

# Create directory if it doesn't exist
mkdir -p ~/.claude/commands/

# Define which commands should be global
GLOBAL_COMMANDS=("commit" "onboard" "verify" "init-features")

# Counter for installed commands
installed=0
skipped=0

# Check if we should force overwrite or prompt
FORCE=false
if [ "$1" = "--force" ] || [ "$1" = "-f" ]; then
  FORCE=true
fi

# Copy each global command
for cmd in "${GLOBAL_COMMANDS[@]}"; do
  source_file=".claude/commands/$cmd.md"
  dest_file="$HOME/.claude/commands/$cmd.md"

  if [ -f "$source_file" ]; then
    # Check if destination exists
    if [ -f "$dest_file" ]; then
      if [ "$FORCE" = true ]; then
        cp "$source_file" "$dest_file"
        echo "✅ Updated /$cmd (forced)"
        ((installed++))
      else
        echo "⏭️  Skipped /$cmd (already exists, use --force to overwrite)"
        ((skipped++))
      fi
    else
      cp "$source_file" "$dest_file"
      echo "✅ Installed /$cmd"
      ((installed++))
    fi
  else
    echo "⚠️  Warning: $source_file not found, skipping"
  fi
done

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
if [ $installed -gt 0 ]; then
  echo "✨ Installed/updated $installed global command(s)"
fi
if [ $skipped -gt 0 ]; then
  echo "⏭️  Skipped $skipped existing command(s)"
  echo "   Run with --force to overwrite existing commands"
fi
echo ""
echo "Available global commands in ALL your projects:"
for cmd in "${GLOBAL_COMMANDS[@]}"; do
  if [ -f "$HOME/.claude/commands/$cmd.md" ]; then
    echo "   • /$cmd"
  fi
done
echo ""
echo "📝 To customize, edit files in: ~/.claude/commands/"
echo "📚 See docs/global-commands.md for more info"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
