---
title: "Risk Register - Implement runs the pre-flight and linters"
summary: "Risks of the P2 pre-flight and lint rules."
status: "active"
version: "0.1.0"
---
# Risk Register - Implement runs the pre-flight and linters

**Feature:** 0000743-implement-preflight-and-linters
**Version:** 0.195.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A parallel step uses the last skill lines below the 1720 cap. | medium | medium | The unit adds 2 lines. CI of the merge queue runs the cap suites. | open |
| R-002 | operational | A repo declares no lint command, so P2 lints nothing. | medium | low | The design template asks for the commands, and the `Lint:` line records `none declared`. | accepted |
| R-003 | security | A lint command from `design.md` runs in the step shell. | low | medium | The human or the chart confirms the design before P2. Hooks still check each command. | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The pack runner keeps `RAVINTIO_PREFLIGHT_ONLY`. | The named command runs the whole suite. The new suite catches it. | open |
