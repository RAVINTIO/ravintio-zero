---
title: "Risk Register - Closing push waits for the pipeline run"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Closing push waits for the pipeline run

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000880-closing-push-waits-for-the-pipeline-run
**Version:** 0.213.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | The driver blocks for the length of one wait while it checks a green PR. | medium | medium | The driver sets `PIPELINE_WAIT_SECONDS=60`. A timeout returns an empty string and the resume rule applies. | open |
| R-002 | technical | Existing queue suites fail, because their stub `gh` has no `run list` answer. | high | low | Each queue suite sets `MQ_PIPELINE_WAIT_BIN` to a passing stub. | open |
| R-003 | security | `MQ_PIPELINE_WAIT_BIN` set in a real environment skips the wait. | low | medium | The variable follows `GH_BIN`. The queue runs in the driver environment that the human controls. | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `pipeline-wait.mjs` runs from the queue worktree and the driver root. | The call needs a working folder argument. | open |
| A-002 | A wait of 60 seconds is enough for a finished run to list. | The driver falls back to the resume rule more often. | open |
