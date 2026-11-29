---
title: "Domain Glossary - Cleanup keeps worktrees with unsaved work"
summary: "Terms used in step 5."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Cleanup keeps worktrees with unsaved work

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000618-cleanup-keeps-dirty-worktrees
**Version:** 0.162.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Step worktree | A folder under `plan/.initiative-worktrees/` where the driver runs one step. | worktree | ravintio-zero |
| Unsaved work | Uncommitted or untracked files, or commits that `origin` lacks. | dirty worktree | ravintio-zero |
| Kept line | An `I-E Delivery: Kept: ...` output line that names a folder the cleanup left in place. | none | ravintio-zero |
