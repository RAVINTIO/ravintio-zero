---
title: "Risk Register - Restart merge"
summary: "Risks of a driver restart that merges the initiative tip."
status: "active"
version: "0.1.0"
---
# Risk Register - Restart merge

**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A merge conflict outside the shared files leaves a merge in progress in the worktree | low | medium | `coordinator-merge.mjs` aborts the merge, and the suite checks that no merge stays | accepted |
| R-002 | technical | The renumber leaves a line half changed | low | low | The step reads its own diff at P3 | accepted |
| R-003 | operational | The merge commit lands on the step branch before its PR | medium | low | The merge queue already merges the tip into the PR branch | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `coordinator-merge.mjs` aborts its merge on a conflict outside the shared files | The worktree keeps a merge in progress, and the driver still stops with `Blocked:` | open |
