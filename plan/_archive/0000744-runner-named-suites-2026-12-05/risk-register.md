---
title: "Risk Register - runner-named-suites"
summary: "Risks of the suite time limit and named runs."
status: "active"
version: "0.1.0"
---
# Risk Register - runner-named-suites

**Feature:** 0000744-runner-named-suites
**Version:** 0.199.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The limit wrapper turns a failing suite into a pass | low | high | REQ-003 tests each exit path | open |
| R-002 | technical | A process leaves the suite's process tree and survives the limit | low | low | Quiet mode captures output in a file, so the runner still ends | accepted |
| R-003 | operational | A loaded machine makes a valid suite pass 1800 seconds | low | medium | `RAVINTIO_SUITE_TIMEOUT` raises the limit | accepted |
| R-004 | technical | A suite that copies the runner pins changed text | medium | low | Update the pin in this step | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | No suite needs more than 1800 seconds | A valid suite fails | open |
| A-002 | `perl` and `ps` exist where `run-tests.sh` runs | The limit does not apply or leaves child processes | open |
