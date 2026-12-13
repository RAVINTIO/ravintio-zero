---
title: "Feature Brief - Closing push waits for the pipeline run"
summary: "The closing push, the merge queue, and the driver wait for the whole pipeline run."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Closing push waits for the pipeline run

**Feature ID:** 0000880-closing-push-waits-for-the-pipeline-run

## Business Goal

A step PR must not reach `ready` or the merge queue on a partial check list. A stale shared file or a conflict after the first CI run must not stop a step that the pack can repair on its own. Backlog entries 0000822, 0000815, and 0000812 cover three gaps.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Fresh base at the closing push | As a step, I merge the initiative branch and rebuild the shared files before the closing push, so that another step's merge cannot leave the backlog index stale (0000822). | must-have | 1 |
| Conflict exit in the standards | As a step, I read the exit 2 of the pipeline wait in I-D Advance, so that a conflict after the closing push gets a merge and a push, not a 60-minute wait (0000815). | must-have | 1 |
| Queue and driver wait for the run | As the merge queue and the driver, we call `pipeline-wait.mjs` after the check wait, so that a partial check list cannot pass (0000812). | must-have | 1 |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Standards, ship skill, `merge-queue.mjs`, `initiative-run.mjs`, `pipeline-wait.mjs` |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| none | none | none |

## Scope Boundaries

### In Scope
- Item 6 and item 7 of I-D Advance in `roadmap-standards.md`, and the ship step text that mirrors them.
- Rule `rm-advance-pipeline-wait` names the exit 2 conflict.
- `waitForChecks` in `merge-queue.mjs` and `greenArchivedPr` in `initiative-run.mjs` call `pipeline-wait.mjs`.
- Tests for each change, in both test trees.

### Out of Scope
- Any push after a failed check. Item 7 keeps "push nothing".
- Any change to `pipeline-wait.mjs` itself. 0000840 built its conflict exit.

### Deferred
- A repair for a base merge that lands after the closing push and fails a shared file check. The step still stops for the coordinator.

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`.
- No guard widens. The change adds waits and no quiet path.

### Assumptions
- `gh run list` and `gh pr view` behave as `pipeline-wait.mjs` already relies on.

## Acceptance Criteria

- [ ] The closing push step merges the initiative branch and rebuilds the shared files before the push.
- [ ] Item 7 still pushes nothing after a failed check.
- [ ] `rm-advance-pipeline-wait` names `pipeline-wait: conflict` and its exit 2.
- [ ] A queue run waits for the pipeline run after the checks pass, and stops on `failed` or `timed out`.
- [ ] A driver check queues a green PR only after the pipeline run has finished.
