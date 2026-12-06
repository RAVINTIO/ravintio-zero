---
title: "Requirement: req-002 - Uncounted resume"
summary: "A session that ends on a Resolved line does not use up a resume."
status: "active"
version: "0.1.0"
---
# Requirement: req-002 - Uncounted resume

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000737-driver-live-stops-and-resumes
**Source:** US-002
**Priority:** must-have

## User Story

As the human on the loop, I keep both resumes after a resolved block.

## Functional Requirements

- The driver compares the build log at the start and at the end of each session.
- If the last added line is a `Resolved:` line, the driver does not count the next resume.
- The comparison skips the summary table, template comments, and divider lines.
- A step gets at most 5 uncounted resumes in one driver run.
- The serial path and the concurrent path follow the same rules.

## Acceptance Criteria

- [ ] AC-1: two resolved blocks leave both resumes
  - Given a step whose first two sessions each end on a new `Resolved:` line
  - When the step then ends its turn early again
  - Then the driver still gives two counted resumes
- [ ] AC-2: work after the resolve counts
  - Given a session that adds a `Resolved:` line and then more lines
  - When the driver resumes the step
  - Then the resume counts against the cap of 2
- [ ] AC-3: the uncounted resumes have a limit
  - Given a step whose every session ends on a new `Resolved:` line
  - When the driver has skipped the count 5 times
  - Then the driver counts the next resumes and stops after 2 of them
