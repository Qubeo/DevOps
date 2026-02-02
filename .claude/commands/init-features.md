# /init-features - Initialize Feature Tracking

Set up GitHub-native feature management for this project.

## What This Does

1. Creates GitHub labels for feature categorization
2. Creates a GitHub Project board for visual tracking
3. Adds feature issue template
4. Updates CLAUDE.md with feature management workflow

## Steps

1. **Create labels:**
```bash
gh label create "feature" --color "0E8A16" --description "New feature" 2>/dev/null || echo "Label 'feature' already exists"
gh label create "enhancement" --color "84B6EB" --description "Enhancement to existing feature" 2>/dev/null || echo "Label 'enhancement' already exists"
gh label create "idea" --color "FBCA04" --description "Feature idea for evaluation" 2>/dev/null || echo "Label 'idea' already exists"
gh label create "epic" --color "3E4B9E" --description "Large feature spanning multiple issues" 2>/dev/null || echo "Label 'epic' already exists"
```

2. **Create GitHub Project:**
```bash
gh project create --title "Features" --owner @me
```

3. **Create issue template directory:**
```bash
mkdir -p .github/ISSUE_TEMPLATE
```

4. **Create feature issue template** (`.github/ISSUE_TEMPLATE/feature.md`):
```markdown
---
name: Feature
about: Propose a new feature
labels: feature, idea
---

## Problem
What problem does this solve? Who is affected?

## Proposal
What should be built?

## Acceptance Criteria
- [ ]
- [ ]
- [ ]

## Implementation Notes
Technical considerations, dependencies, risks

## Related
Related issues, discussions, or external links
```

5. **Add to CLAUDE.md** (if section doesn't exist):
```markdown
## Feature Management
- Use GitHub Issues with labels: `feature`, `enhancement`, `idea`, `epic`
- Project board: Check `gh project list` for "Features" board
- Template: Use "Feature" issue template for consistency
- Workflow: `idea` → `feature` → `in-progress` → `done`
- Link in commits: `feat: add X (closes #123)`
```

## After Running

1. Visit your GitHub repo to see the new labels
2. Find your project board: `gh project list`
3. Create your first feature: `gh issue create --label feature --template feature.md`
4. Open project board in browser: `gh project view <number> --web`

## Customization

- Adjust labels/colors to match your workflow
- Modify issue template fields as needed
- Add project views (by priority, by status, etc.)
