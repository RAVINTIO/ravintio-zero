---
title: "Requirement: REQ-001 - CI client job"
summary: "A CI job installs the locked Langfuse packages and runs the real client tests."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - CI client job

**Feature:** 0000751-ci-runs-langfuse-client-tests
**Source:** US-001
**Priority:** must-have

## User Story

As a pack maintainer, I get a failed check if a package upgrade breaks `sdk.mjs`, so that no broken reporter merges.

## Functional Requirements
- `.github/workflows/ravintio.yml` holds a job `eval-langfuse-client` with the pull request guard of the other jobs.
- The job runs `npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse`, then `test-0000643-req-007-rejected-upload.sh` from `src/ravintio-zero/tests/`.
- The consumer template `hooks/ravintio.yml` does not change.

## Acceptance Criteria
- [ ] AC-1: the job installs, then tests
  - Given the workflow file
  - When a reader takes the `eval-langfuse-client` job
  - Then the approved `npm ci` command comes before the client suite
  - And the job sets `RAVINTIO_REQUIRE_LANGFUSE` and `EVAL_SCRIPTS`
- [ ] AC-2: the job holds no extra rights
  - Given the same job
  - When a reader takes its settings
  - Then it has read-only contents, a pinned checkout with no kept token, and no secret
- [ ] AC-3: CI runs the real tests
  - Given the step pull request
  - When the `eval-langfuse-client` job runs
  - Then it passes and its log holds no `SKIP` line

## Dependencies
- REQ-002
