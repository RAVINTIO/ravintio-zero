---
title: "Requirement: REQ-001 - wait verdict"
summary: "pipeline-wait.mjs passes only on a finished pipeline run for the head."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - wait verdict

**Feature:** 0000748-advance-waits-for-pipeline
**Source:** US-001
**Priority:** must-have

## User Story

As a step agent, I wait for the pipeline run of the PR head, so that `ready` never follows a partial check list.

## Functional Requirements

- `node ravintio-zero/scripts/pipeline-wait.mjs [--branch {b}] [--sha {s}]` polls `gh run list --branch {b} --limit 100 --json databaseId,workflowName,headSha,status,conclusion`.
- The branch defaults to the current branch. The sha defaults to the commit of `HEAD`.
- It keeps the runs of the sha and judges the run with the highest `databaseId` for each workflow.
- If `.github/workflows/ravintio.yml` exists, its `name:` value must be one of those workflows.
- `PIPELINE_WAIT_SECONDS` (default 3600) and `PIPELINE_WAIT_POLL` (default 15) set the limit and the interval.
- It prints one final line that starts `pipeline-wait: passed`, `pipeline-wait: failed`, or `pipeline-wait: timed out`.

## Acceptance Criteria

- [ ] AC-1: a finished pipeline passes
  - Given every judged run is `completed` with `success`, `skipped`, or `neutral`
  - When the script runs
  - Then it exits 0 and prints `pipeline-wait: passed`
- [ ] AC-2: a missing or unfinished pipeline never passes
  - Given an empty list, other checks without the pipeline run, only runs of another sha, or an unfinished run
  - When the script runs past its limit
  - Then it exits 1 and prints `pipeline-wait: timed out`
- [ ] AC-3: a failed run fails at once
  - Given a judged run that is `completed` with any other conclusion
  - When the script reads it
  - Then it exits 1 and prints `pipeline-wait: failed` with the workflow name

## Dependencies

- None

## Input Validation

- [ ] Input source: `gh` standard output
- [ ] Allowed character pattern for a printed workflow name: `[A-Za-z0-9 ._-]`, all other characters stripped
- [ ] Maximum length: 80 characters
- [ ] Failure behaviour: unparsable output counts as a failed read, per REQ-002
- [ ] Logging policy: the script prints the sanitised name only
