---
title: "Risk Register - Cleanup keeps worktrees with unsaved work"
summary: "Risks of changing worktree removal in the delivery cleanup."
status: "active"
version: "0.1.0"
---
# Risk Register - Cleanup keeps worktrees with unsaved work

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000618-cleanup-keeps-dirty-worktrees
**Version:** 0.162.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | Without `--force`, git refuses a worktree that holds a submodule or a lock, so a clean worktree stays | low | low | The script prints the git error in a `Kept:` line and continues | open |
| R-002 | technical | The 0000581 fixture worktrees have no `origin`, so the unpushed check fails them | medium | low | The script skips the check when no `origin` remote exists | open |
| R-003 | operational | A worktree's `.t/` folder is untracked and keeps every worktree | low | medium | `git status --porcelain` omits ignored files, and a test covers an ignored file | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Both pack trees stay identical | A mirror test fails and the step syncs the trees | open |
