---
description: Create a pull request with description from commits
---
Create a pull request:

1. **Verify changes**: Run `bun run typecheck && bun test && bun run lint`

2. **Check branch state**:
   - Current branch: `git branch --show-current`
   - Commits to include: `git log main..HEAD --oneline`
   - Ensure pushed to remote: `git push -u origin HEAD`

3. **Create PR**:
   ```bash
   gh pr create --title "[type]: brief description" --body "## Summary
   - Key change 1
   - Key change 2

   ## Test Plan
   - How to verify this works

   ## Notes
   - Any additional context"
   ```

4. **Return PR URL** for review

PR title or description (optional):
$ARGUMENTS
