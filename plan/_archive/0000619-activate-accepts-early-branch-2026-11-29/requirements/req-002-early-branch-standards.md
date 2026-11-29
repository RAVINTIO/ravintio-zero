---
title: "Requirement: REQ-002 - Early-branch standards"
summary: "The roadmap standards describe the early-branch order and the draft-path form."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Early-branch standards

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000619-activate-accepts-early-branch
**Source:** US-002
**Priority:** must-have

## User Story

As a coordinator, I read the early-branch order in the roadmap standards, so that I know the early-branch flow works.

## Functional Requirements
- The I-A Chart section says the human may cut the initiative branch first. It says backlog entries land through `chore/` PRs and the chart stays a draft.
- The I-B Activate section says activation takes a draft path when the branch holds no draft.
- Both pack trees hold the same text.

## Acceptance Criteria
- [ ] AC-1: standards name the early-branch order
  - Given the roadmap standards
  - When a test reads the rule anchors `rm-early-branch-chart` and `rm-early-branch-activate`
  - Then each anchor line names the early branch and, for activate, the draft path
- [ ] AC-2: trees match
  - Given both pack trees
  - When a test compares the two standards files without anchors
  - Then the files are identical

## Dependencies
- REQ-001 sets the behaviour the text describes.
