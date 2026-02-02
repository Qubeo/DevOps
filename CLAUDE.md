# DevOps - Solo Developer Workflow

Personal DevOps toolkit and workflow automation for solo product development.

## Tech Stack
- Runtime: Bun
- Language: TypeScript (strict mode)
- Testing: Bun test (built-in)
- Linting: ESLint + Prettier

## Commands
- `bun run dev` - Development server
- `bun test` - Run tests
- `bun test --watch` - Watch mode
- `bun run build` - Production build
- `bun run lint` - ESLint
- `bun run typecheck` - tsc --noEmit

## Architecture
```
/src           - Source code
/tests         - Test files (mirror src structure)
/scripts       - Utility scripts
/docs          - Documentation
/.claude       - Claude commands and settings
/.github       - GitHub Actions workflows
```

## Conventions
- Functional style, named exports (no default exports)
- Types in separate .ts files when shared
- Tests co-located or in /tests mirroring structure
- Error handling: Result pattern or typed errors
- Trunk-based development (direct to main for small changes)

## Verification
After any change: `bun run typecheck && bun test && bun run lint`
If UI changes: verify in browser at localhost:3000

## Slash Commands

### Global Commands (Install to `~/.claude/commands/`)
These should be available across all your projects:
- `/commit` - Verify, commit, push workflow
- `/onboard` - Re-familiarize with project after absence
- `/verify` - Run full verification suite
- `/init-features` - Set up GitHub feature tracking

### Project-Specific Commands (In `.claude/commands/`)
These can override or extend global commands:
- `/review` - Self-review checklist before merging
- `/fix-types` - Analyze and fix TypeScript errors
- `/add-tests` - Generate tests for specified file
- `/pr` - Create pull request with description

**Note:** Claude Code looks for commands in both `~/.claude/commands/` (global) and `./.claude/commands/` (project). Project commands override global ones with the same name.

## Git Workflow
- Trunk-based: commit directly to main for small verified changes
- Feature branches only for risky/multi-day exploratory work
- Conventional commits: feat|fix|refactor|test|docs|chore
- Every commit should pass verification

## Key Decisions
<!-- Add architectural decisions here as you make them -->

## Gotchas
<!-- Add project-specific gotchas and learnings here -->
