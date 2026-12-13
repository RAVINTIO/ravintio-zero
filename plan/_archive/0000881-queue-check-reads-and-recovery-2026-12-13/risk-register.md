---
title: "Risk Register - Queue check reads and recovery"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Queue check reads and recovery

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery
**Version:** 0.214.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The conclusion read passes a PR while a required check has not started | low | medium | The read needs at least one run and every run `completed` with `success`. The pipeline wait still runs after it. | open |
| R-002 | operational | The empty commit races with a push by the step | low | low | The queue runs after the step wrote `ready`, so the step pushes no more. A rejected push stops the queue with the git error. | open |
| R-003 | security | A GitHub annotation message carries control characters or a long text into a stop line | low | low | The helper strips control characters and cuts the quote to 300 characters. It never runs the text. | open |
| R-004 | technical | A restart commit saves a file the step meant to leave out | low | low | The commit covers tracked files only. The step branch keeps the change and the human reviews the PR. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `gh run list --commit` lists runs for a commit within one poll | The recovery waits for the next poll | open |
| A-002 | A billing failure shows as a check run annotation | The stop line keeps the generic text | open |
