---
description: Run full verification suite (typecheck, test, lint)
---
Run the complete verification suite to ensure code quality:

```bash
bun run typecheck && bun test && bun run lint
```

If any step fails:
1. Fix the issues found
2. Re-run verification
3. Only proceed when all checks pass

$ARGUMENTS
