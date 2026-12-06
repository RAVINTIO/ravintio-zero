---
title: "Risk Register - 0000748-advance-waits-for-pipeline"
summary: "Risks of the pipeline wait and the base merge changes."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000748-advance-waits-for-pipeline

**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A consumer pipeline with a path filter starts no run, and the wait times out | low | medium | The timeout line names the missing workflow | open |
| R-002 | technical | The merge queue still accepts a partial check list after its version push | medium | medium | P4 files a backlog entry | open |
| R-003 | technical | A step runs `id-collisions.mjs` after a later commit, and `HEAD` is no merge | low | low | The command exits 2 and names the reason | mitigated |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `gh run list` returns `headSha`, `workflowName`, and `databaseId` | The wait times out | open |
