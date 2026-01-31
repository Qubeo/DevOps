---
description: Self-review checklist before merging changes
---
Perform a self-review of the current changes:

## Code Quality
- [ ] Code is readable and self-documenting
- [ ] No commented-out code left behind
- [ ] No console.log/debug statements remaining
- [ ] Error handling is appropriate

## Types & Safety
- [ ] TypeScript types are accurate (no `any` unless justified)
- [ ] No type assertions (`as`) without good reason
- [ ] Edge cases are handled

## Tests
- [ ] New code has tests
- [ ] Existing tests still pass
- [ ] Tests cover the happy path and key edge cases

## Security
- [ ] No secrets or credentials in code
- [ ] User input is validated
- [ ] No obvious injection vulnerabilities

## Performance
- [ ] No obvious performance issues
- [ ] No unnecessary re-renders (if React)
- [ ] No N+1 queries (if database)

## Final Check
Run: `bun run typecheck && bun test && bun run lint`

Review focus (optional):
$ARGUMENTS
