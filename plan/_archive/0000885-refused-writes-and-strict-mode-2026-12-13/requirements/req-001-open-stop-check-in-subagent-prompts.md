---
title: "Requirement: REQ-001 - Subagent prompts name the open-stop check"
summary: "The dispatch standard tells a dispatching agent to read the step's open stops before it starts a subagent."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Subagent prompts name the open-stop check

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000885-refused-writes-and-strict-mode
**Source:** US-001
**Priority:** must-have

## User Story

As a step session, I read the open stops before I start a subagent, so that no subagent works for a stopped step. (0000803)

## Functional Requirements
- `agent-dispatch-standards.md` holds the rule `ob-dispatch-open-stops`. It tells the dispatching agent to read the build log for a `Blocked:` line with no later `Resolved:` line before each dispatch.
- With an open stop, the dispatching agent starts no subagent and does no work for the stopped step.
- Each prompt in the dispatch skeleton tells the subagent to stop and report if the build log shows an open stop. It also tells the subagent that a refusal covers every route to the write.
- The orchestrator `Subagent Dispatch` section already points to the standard, so the orchestrator text needs no new line.

## Acceptance Criteria
- [ ] AC-1: The rule exists
  - Given the pack standards
  - When a suite reads the rule `ob-dispatch-open-stops`
  - Then the text names `Blocked:`, `Resolved:`, and "starts no subagent"
- [ ] AC-2: The skeleton prompts name the check
  - Given the dispatch skeleton in `agent-dispatch-standards.md`
  - When a suite reads each `prompt:` line
  - Then each line names the open-stop check
- [ ] AC-3: The orchestrator names the standard
  - Given the orchestrator `Subagent Dispatch` section
  - When a suite reads it
  - Then it names `agent-dispatch-standards.md`

## Dependencies
- None.
