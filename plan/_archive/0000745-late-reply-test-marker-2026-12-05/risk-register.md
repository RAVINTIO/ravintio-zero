---
title: "Risk Register - The late-reply test waits on a marker"
summary: "Risks of the test change and their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - The late-reply test waits on a marker

**Feature:** 0000745-late-reply-test-marker
**Version:** 0.199.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A Node release stops the preload from reaching the `readFileSync` import of the hook. | low | low | The marker assertion fails and shows the cause. CI runs the pinned Node version. | open |
| R-002 | technical | A parallel step edits the same suite. | low | low | Merge the initiative branch and rerun the suite. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The hook reads the transcript with `readFileSync` from `node:fs`. | No marker appears and the case fails. | open |
