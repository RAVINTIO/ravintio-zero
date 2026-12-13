---
title: "Requirement: REQ-002 - Conflict exit in the rule"
summary: "Rule rm-advance-pipeline-wait and item 7 name the pipeline-wait conflict exit."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Conflict exit in the rule

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000880-closing-push-waits-for-the-pipeline-run
**Source:** US-002
**Priority:** must-have

## User Story

As a step, I read exit 2 of the wait in I-D Advance, so that a conflict gets a merge and a push. (0000815)

## Functional Requirements
- Rule `rm-advance-pipeline-wait` names the line `pipeline-wait: conflict` and exit 2.
- On that line, the step merges `origin/initiative/{id}-{slug}`, runs the shared file steps of rule `rm-advance-mergeable`, pushes, and runs the wait again.
- Item 7 names the same exit for the closing wait. A conflict is no failed check, so the step may push.
- `pipeline-wait.mjs` stays as it is. Commit `34d70039` built its conflict exit.

## Acceptance Criteria
- [ ] AC-1: The rule names the conflict exit
  - Given the roadmap standards
  - When a suite reads rule `rm-advance-pipeline-wait`
  - Then it names `pipeline-wait: conflict`, exit 2, the merge, the push, and the second wait
- [ ] AC-2: Item 7 names the conflict exit
  - Given the roadmap standards
  - When a suite reads item 7 of I-D Advance
  - Then it names `pipeline-wait: conflict` and still says to push nothing after a failed check
- [ ] AC-3: The script keeps its exit
  - Given `pipeline-wait.mjs` and a stub `gh` whose PR reads `CONFLICTING`
  - When the wait runs
  - Then it exits 2 with a `pipeline-wait: conflict` line

## Dependencies
- REQ-001 for the shared file steps.
