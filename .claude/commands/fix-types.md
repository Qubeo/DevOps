---
description: Analyze and fix TypeScript errors
---
Analyze and fix TypeScript errors in the codebase:

1. **Run typecheck**: `bun run typecheck` (or `bunx tsc --noEmit`)

2. **Analyze errors**: Group by type:
   - Missing types/interfaces
   - Type mismatches
   - Null/undefined handling
   - Import issues

3. **Fix systematically**:
   - Start with type definition issues (they cascade)
   - Then fix type mismatches
   - Finally handle null checks

4. **Verify**: Re-run typecheck to confirm all fixed

Focus on specific file or error type (optional):
$ARGUMENTS
