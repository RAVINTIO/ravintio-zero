---
title: "Risk Register - 0000619-activate-accepts-early-branch"
summary: "Technical and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000619-activate-accepts-early-branch

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000619-activate-accepts-early-branch
**Version:** 0.162.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A branch switch removes the tracked draft from the working tree before the script reads it | medium | medium | The script reads the draft text before it switches branch | open |
| R-002 | security | A named path points outside the repo or through a symlink and the script reads a foreign file | low | medium | The script resolves the path, checks the root, and refuses a symlink. AC-3 tests it. | open |
| R-003 | technical | A suite pins the activate output or the standards text | medium | low | The step updates the pin in the same step and logs a `Rework:` line | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The human cuts the early branch by hand | The deferred cut command becomes required | open |
| A-002 | The named draft sits in the working tree of the running repo | The script cannot read the chart | open |
