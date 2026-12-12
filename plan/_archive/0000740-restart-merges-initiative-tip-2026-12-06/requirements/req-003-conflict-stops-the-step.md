---
title: "Requirement: REQ-003 - a conflict outside the shared files stops the step"
summary: "A restart merge that conflicts outside the shared files stops the step with a Blocked line."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - a conflict outside the shared files stops the step

**Feature:** 0000740-restart-merges-initiative-tip
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I see a restart stop on a conflict no script resolves, so that the step keeps its work.

## Functional Requirements

- If the merge conflicts on any file outside the shared files, the driver stops with `I-C Run: Blocked: step {n} worktree could not merge the initiative branch`. The line names the files.
- The worktree keeps its own commits and holds no merge in progress.
- No session starts.
- If the merge script cannot run, the driver stops the same way. `COORDINATOR_MERGE_BIN` replaces the script path, as `MERGE_QUEUE_BIN` does for the queue.

## Acceptance Criteria

- [ ] AC-1: conflict on another file
  - Given an own commit and a tip commit that change one source file in different ways
  - When the driver restarts the step
  - Then the driver exits 1 with the `Blocked:` line, and the line names the file
- [ ] AC-2: worktree left clean
  - Given the stop in AC-1
  - When the agent reads the worktree
  - Then no `MERGE_HEAD` exists, the head equals the own commit, and no session started
- [ ] AC-3: merge script cannot run
  - Given `COORDINATOR_MERGE_BIN` names a script that does not exist
  - When the driver restarts the step
  - Then the driver exits 1 with the `Blocked:` line and no session starts

## Dependencies

- REQ-001.
