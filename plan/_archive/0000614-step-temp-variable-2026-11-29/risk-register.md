---
title: "Risk Register - Step scratch uses RAVINTIO_STEP_TMP"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.153.0"
---
# Risk Register - Step scratch uses RAVINTIO_STEP_TMP

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000614-step-temp-variable
**Version:** 0.153.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A suite that expects its `TMPDIR` outside a git repo fails when the run folder sits in the worktree | medium | medium | `GIT_CEILING_DIRECTORIES` names the run folder, and REQ-003 tests it | open |
| R-002 | technical | The guard in `commit_workspace_pack` ends a suite that today passes by running in the current folder | low | low | Run the full suite in CI and compare with the baseline | open |
| R-003 | operational | A `.t` path plus the run folder name passes the 104-character socket limit | low | low | The driver already stops for a path that is too long | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Claude Code passes `RAVINTIO_STEP_TMP` to the Bash tool unchanged | The agent sees no variable and keeps today's behaviour | open |
| A-002 | The 19 `make_workspace` helpers share one pattern | A helper needs its own edit, which the unit lists | open |
