---
title: "Requirement: REQ-003 - Fork wording rule"
summary: "Chart words each fork in active voice under 25 words and names the source that settles a state fork."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Fork wording rule

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000896-prose-check-friction
**Source:** US-003 (0000705)
**Priority:** should-have

## User Story

As the human, I read each chart fork in active voice under 25 words. The build log then commits with no prose finding.

## Functional Requirements

- The Chart-time decisions section tells Chart to word each fork with no passive verb and under 25 words.
- The same section tells Chart to name the file or command that settles a fork about a state.
- The prose check stays unchanged. It never skips a `Decision applied` line.

## Acceptance Criteria

- [ ] AC-1: Wording rule
  - Given `roadmap-standards.md`
  - When a suite reads the Chart-time decisions section
  - Then it holds the no-passive and 25-word rule for a fork
- [ ] AC-2: State source rule
  - Given the same section
  - When a suite reads it
  - Then it tells Chart to name the file or command that settles a state fork
- [ ] AC-3: No skip
  - Given the prose rules module
  - When a suite checks a `Decision applied` line with a passive verb outside a fence
  - Then the prose check reports the breach

## Dependencies

- None.
