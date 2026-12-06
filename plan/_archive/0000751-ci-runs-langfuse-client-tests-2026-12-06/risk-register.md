---
title: "Risk Register - CI runs the real Langfuse client tests"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - CI runs the real Langfuse client tests

**Feature:** 0000751-ci-runs-langfuse-client-tests
**Version:** 0.202.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | security | A locked package holds harmful code and runs on the runner | low | medium | Install scripts stay off, the job has read-only contents and no secret, and the lockfile fixes each version | open |
| R-002 | operational | The npm registry fails during a run and the job fails | low | low | Rerun the job | accepted |
| R-003 | technical | Nobody sets the job as a required check, so a red job does not block a merge | medium | medium | The merge queue and the step wait on every check. The PR names the admin setting. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `ubuntu-latest` ships Node.js 22 or later | The job fails on the step pull request | open |
