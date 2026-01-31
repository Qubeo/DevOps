---
description: Verify, commit and push changes with conventional commits
---
Complete the commit workflow:

1. **Verify first**: Run `bun run typecheck && bun test && bun run lint`
   - If any fail, fix them before proceeding

2. **Stage changes**: Stage relevant files (not blindly all files)
   - Review what's being staged with `git status`
   - Avoid staging sensitive files (.env, credentials, etc.)

3. **Write commit message** using conventional commits:
   - `feat:` new feature
   - `fix:` bug fix
   - `refactor:` code improvement (no behavior change)
   - `test:` adding or updating tests
   - `docs:` documentation only
   - `chore:` maintenance tasks

4. **Push to origin**: `git push`

If this is a work-in-progress or the message is provided:
$ARGUMENTS
