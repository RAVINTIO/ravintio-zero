---
title: "Requirement: REQ-002 - A refusal covers every route to a write"
summary: "hook-enforcement.md says that a refusal covers a heredoc, tee, and a redirect, and that a second route is never a sanctioned one."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - A refusal covers every route to a write

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000885-refused-writes-and-strict-mode
**Source:** US-002
**Priority:** must-have

## User Story

As a pack maintainer, I read that a refusal covers every route to a write, so that no agent takes a second route. (0000803)

## Functional Requirements
- `hook-enforcement.md` holds the rule `ob-hook-refusal-all-routes` after `ob-hook-write-route`.
- The rule says that a refusal on a write covers every route to that write. It names the Write tool, a heredoc, `tee`, and a redirect.
- The rule says a subagent that finds a refusal in the build log makes no write by another route. It also says a temp folder such as `/tmp` is no exception.
- The rule does not change what `gate-write` blocks.

## Acceptance Criteria
- [ ] AC-1: The rule names the routes
  - Given `hook-enforcement.md`
  - When a suite reads the rule `ob-hook-refusal-all-routes`
  - Then the text names "heredoc", "`tee`", "redirect", and "Write tool"
- [ ] AC-2: The rule covers a temp folder
  - Given the same rule
  - When a suite reads it
  - Then the text names `/tmp` and says it is no exception
- [ ] AC-3: The rule keeps the guard as it is
  - Given the rule text
  - When a suite reads it
  - Then the text says the rule changes no guard, and the diff of `gate-write.mjs` holds no line

## Dependencies
- REQ-001 (the dispatch prompts point to this rule).
