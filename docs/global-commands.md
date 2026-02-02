# Global Commands Setup

## What Are Global Commands?

Global commands are Claude Code slash commands available in **all your projects**, not just one. They live in `~/.claude/commands/` and are perfect for workflow commands you use everywhere.

## Command Resolution Hierarchy

When you type `/command`, Claude Code looks in this order:

1. **`./.claude/commands/command.md`** - Project-specific (highest priority)
2. **`~/.claude/commands/command.md`** - Global fallback

**Example:**
- You have `/commit` in `~/.claude/commands/commit.md` (global)
- Project A has its own `/commit` in `./.claude/commands/commit.md` (custom)
- Project B has no local `/commit`, uses the global one

## Recommended Global Commands

These commands should work across all projects:

| Command | Purpose |
|---------|---------|
| `/commit` | Verify, commit, push workflow |
| `/onboard` | Re-familiarize with project after time away |
| `/verify` | Run full verification suite (adapt to project type) |
| `/init-features` | Set up GitHub feature tracking |

## Installation

### Option 1: Manual Copy (One-time Setup)

```bash
# Create global commands directory
mkdir -p ~/.claude/commands/

# Copy commands from this template
cp .claude/commands/commit.md ~/.claude/commands/
cp .claude/commands/onboard.md ~/.claude/commands/
cp .claude/commands/verify.md ~/.claude/commands/
cp .claude/commands/init-features.md ~/.claude/commands/
```

### Option 2: Symlink (Advanced)

If you want to maintain global commands in a git repo:

```bash
# Keep global commands in this repo
mkdir -p ~/dotfiles/claude/commands

# Move commands there
mv .claude/commands/{commit,onboard,verify,init-features}.md ~/dotfiles/claude/commands/

# Symlink to global location
ln -s ~/dotfiles/claude/commands ~/.claude/commands

# Now you can version control your global commands
cd ~/dotfiles && git init
```

### Option 3: Script (Automated)

Create `scripts/install-global-commands.sh`:

```bash
#!/bin/bash
set -e

echo "Installing global Claude Code commands..."

# Create directory
mkdir -p ~/.claude/commands/

# Copy global commands
for cmd in commit onboard verify init-features; do
  if [ -f ".claude/commands/$cmd.md" ]; then
    cp ".claude/commands/$cmd.md" ~/.claude/commands/
    echo "✓ Installed /$cmd"
  fi
done

echo "✅ Global commands installed to ~/.claude/commands/"
echo "These commands are now available in all your projects."
```

Run with: `bash scripts/install-global-commands.sh`

## Customizing Commands

### Making a Command More Generic

If a command references project-specific tools (like `bun`), make it adaptable:

**Bad (too specific):**
```bash
bun run typecheck && bun test && bun run lint
```

**Good (adapts to project):**
```bash
# Check what's available and use it
if [ -f "package.json" ]; then
  # Node/Bun project
  if command -v bun &> /dev/null; then
    bun run typecheck && bun test && bun run lint
  else
    npm run typecheck && npm test && npm run lint
  fi
elif [ -f "Cargo.toml" ]; then
  # Rust project
  cargo check && cargo test && cargo clippy
fi
```

### Creating Project-Specific Overrides

When a project needs different behavior:

1. Copy the global command to `./.claude/commands/`
2. Modify it for this project
3. The local version takes precedence

**Example:** Your Rust project needs a different `/verify`:

```bash
# Copy and customize
cp ~/.claude/commands/verify.md ./.claude/commands/verify.md
# Edit to run: cargo check && cargo test && cargo clippy
```

## Best Practices

1. **Keep global commands generic** - They should work in most projects
2. **Use project detection** - Check for `package.json`, `Cargo.toml`, etc.
3. **Document overrides** - Note in CLAUDE.md when you override a global command
4. **Version control globals** - Keep them in a dotfiles repo
5. **Update carefully** - Global changes affect all projects

## Testing New Commands

Before making a command global:

1. Create it in a project's `./.claude/commands/`
2. Use it in that project for a while
3. When stable, promote to `~/.claude/commands/`
4. Add to this template so new projects get it

## Troubleshooting

**Command not found:**
```bash
# Check if file exists
ls -la ~/.claude/commands/

# Check if Claude Code recognizes it
# (Use /help in Claude Code)
```

**Wrong version running:**
```bash
# Check for local override
ls -la ./.claude/commands/

# Remember: local always wins over global
```

**Permission issues:**
```bash
# Ensure files are readable
chmod 644 ~/.claude/commands/*.md
```

## Related

- See `CLAUDE.md` for project-specific command documentation
- See `.claude/commands/` for template commands
- See [Claude Code docs](https://docs.anthropic.com/claude-code) for more info
