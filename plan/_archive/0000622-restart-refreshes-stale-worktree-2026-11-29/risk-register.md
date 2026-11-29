---
title: "Risk Register - Restarted step refreshes a stale worktree"
summary: "Risks of the driver and watcher changes."
status: "active"
version: "0.1.0"
---
# Risk Register - Restarted step refreshes a stale worktree

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000622-restart-refreshes-stale-worktree
**Version:** 0.163.0
**Overall Risk Level:** medium

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The driver writes `ready` for a PR whose checks change later | low | medium | The merge queue still runs its own title, archive, and CI checks before the merge | open |
| R-002 | technical | `gh` lists at most 100 files, so a `plan/current/` path beyond that is hidden | low | medium | The merge queue `checkArchived` reads the full tree and stops the merge | open |
| R-003 | operational | A fast-forward fails on a worktree with unsaved work | low | low | The driver stops with the git error and the coordinator cleans the worktree | open |
| R-004 | technical | A suite pins driver or watcher text that the step edits | medium | low | Run the touched suites, update the pin, and log a `Rework:` line | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `gh pr list --json statusCheckRollup` lists every check of the PR head | The driver queues a PR with a check it never saw, so the rule requires a non-empty list | open |
| A-002 | A step with no commits of its own has a head that is an ancestor of the initiative ref | The driver refreshes nothing and the step runs on an old chart, as today | open |
| A-003 | Both pack trees stay identical | A mirror test fails and the step syncs the trees | open |
