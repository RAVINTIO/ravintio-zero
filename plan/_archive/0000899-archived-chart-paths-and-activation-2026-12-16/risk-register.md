---
title: "Risk Register - Archived chart paths and activation"
summary: "Risks for step 23."
status: "active"
version: "0.1.0"
---
# Risk Register - Archived chart paths and activation

**Feature:** 0000899-archived-chart-paths-and-activation
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A workflow suite pins the job text and fails on the new step | medium | low | Run the workflow suites in the unit | open |
| R-002 | operational | A log move during a live run hides a real stop | low | medium | Move nothing while the driver lock exists | mitigated |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Component docs never need to name the active chart | A PR fails and needs new wording | open |
