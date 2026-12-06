---
title: "Risk Register - 0000737-driver-live-stops-and-resumes"
summary: "Risks of the driver change."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000737-driver-live-stops-and-resumes

**Feature:** 0000737-driver-live-stops-and-resumes
**Version:** 0.195.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A stop line written by mistake stops the run after the step removes it | low | low | A `Resolved:` line clears the record | accepted |
| R-002 | technical | A loaded machine delays a read, and a short-lived line passes | low | medium | The driver reads on each stream event and each second | accepted |
| R-003 | security | A step could delete the record file in the log folder | low | medium | The driver also holds the record in memory for the run | mitigated |
| R-004 | technical | An existing driver suite rewrites a stop line between two driver runs and now stops | medium | low | P2 runs every driver suite | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A step writes and rewrites a stop line in separate tool calls | The driver never sees the line | open |
