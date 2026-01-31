# Solo Developer Workflow Template

A lean, clean, coherent workflow template for solo product developers using Claude Code and Bun.

## What's Included

- **CLAUDE.md** - Project constitution that Claude reads automatically
- **Slash commands** - 7 essential commands for common workflows
- **GitHub Actions** - CI pipeline with Bun (typecheck, test, lint, build)
- **Git workflow** - Trunk-based development setup
- **Global commands** - `/onboard` and `/new-project` for all projects

## Quick Start

### Using This Template

```bash
# Create a new project from this template
gh repo create my-new-project --template yourname/DevOps --private --clone
cd my-new-project

# Initialize Bun project
bun init

# Update CLAUDE.md with your project details
# Then start coding!
```

### Available Commands

| Command | Purpose |
|---------|---------|
| `/verify` | Run typecheck + test + lint |
| `/commit` | Verify → commit → push workflow |
| `/onboard` | Re-orient after time away |
| `/review` | Self-review checklist |
| `/fix-types` | Fix TypeScript errors |
| `/add-tests` | Generate tests for code |
| `/pr` | Create pull request |

### Workflow Philosophy

- **Lean**: Minimal overhead for one person
- **Clean**: Well-structured and maintainable
- **Coherent**: Consistent across all projects
- **Non-leaky**: No context loss between sessions

## Philosophy

Based on best practices from:
- [Claude Code Engineering](https://www.anthropic.com/engineering/claude-code-best-practices)
- [Wardley Mapping](https://learnwardleymapping.com/)
- [Trunk-Based Development](https://trunkbaseddevelopment.com/)
- [Moldable Development](https://moldabledevelopment.com/)

## Tech Stack

- **Runtime**: Bun (faster than Node.js)
- **Language**: TypeScript (strict mode)
- **Testing**: Bun test (built-in)
- **CI**: GitHub Actions
- **Git**: Trunk-based development

## License

MIT - Use this however you want
