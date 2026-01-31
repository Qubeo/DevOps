---
description: Generate tests for specified file or function
---
Generate comprehensive tests for the specified code:

1. **Analyze the target**: Read and understand the code to test

2. **Identify test cases**:
   - Happy path (normal operation)
   - Edge cases (empty, null, boundaries)
   - Error cases (invalid input, failures)

3. **Write tests** using Bun test:
   ```typescript
   import { describe, test, expect } from "bun:test";

   describe("functionName", () => {
     test("should handle normal case", () => {
       expect(result).toBe(expected);
     });
   });
   ```

4. **Run tests**: `bun test [test-file]`

5. **Coverage check**: Ensure key paths are covered

Target file or function to test:
$ARGUMENTS
