---
title: "Risk Register - 0000897-ship-template-and-test-writer-text"
summary: "Risks of the six text fixes."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000897-ship-template-and-test-writer-text

**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The ship skill passes its 135-line cap | medium | low | Add one line only | open |
| R-002 | technical | An edited doc step breaks the process trace | medium | low | Record the trace again | open |
| R-003 | operational | Another step edits the same skill file | medium | medium | Merge the initiative branch before the closing push | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | No script reads the iteration log by name | That reader misses the log | open |
