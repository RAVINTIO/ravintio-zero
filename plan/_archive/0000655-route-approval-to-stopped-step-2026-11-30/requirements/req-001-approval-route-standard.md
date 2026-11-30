---
title: "Requirement: REQ-001 - Approval route in the roadmap standards"
summary: "The roadmap standards name one route for a human approval to reach a stopped step."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Approval route in the roadmap standards

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000655-route-approval-to-stopped-step
**Source:** US-001
**Priority:** must-have

## User Story

As a coordinator, I commit the approval on the step's `feat/` branch before the restart, so that the step finds it.

## Functional Requirements
- `roadmap-standards.md` holds a section with the rule anchor `rm-approval-route`.
- The rule says the coordinator commits the approval on the step's `feat/` branch in its worktree before the restart.
- The rule says one commit holds the proposal status change and the `Resolved:` line.
- The rule says a PR into the initiative branch does not deliver an approval.
- The rule says the coordinator reports a failed commit and does not restart the step.

## Acceptance Criteria
- [ ] AC-1: Route and commit
  - Given the roadmap standards in either pack tree
  - When a reader looks up rule `rm-approval-route`
  - Then the rule names the `feat/` branch, the step worktree, and the restart order
  - And the rule says one commit holds the status change and the `Resolved:` line
- [ ] AC-2: PR route refused
  - Given the same rule
  - When a reader looks for the PR route
  - Then the rule says a PR into the initiative branch does not deliver an approval
- [ ] AC-3: Failed commit
  - Given the same rule
  - When the commit fails
  - Then the rule says the coordinator reports the git error and does not restart the step

## Dependencies
- None
