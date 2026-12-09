---
title: "Requirement: REQ-001 - Verification record"
summary: "A record marks the four Codex criteria as not verified and states the trial evidence."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Verification record

**Feature:** 0000752-codex-real-run
**Source:** US-001
**Priority:** must-have

## User Story

As a pack maintainer, I read which Codex criteria hold and which stay open, so that no one treats an unverified hook as verified.

## Functional Requirements
- `plan/current/codex-criteria-record.md` lists the four criteria of entry 0000699 and assumptions A-001 and A-002. Each row holds a result and its evidence.
- The record states the trial evidence and the 5-hour usage-limit stop.
- `docs/architecture-overview.md` states in one sentence that no real run has verified the criteria. The sentence says a later build runs it.

## Acceptance Criteria
- [ ] AC-1: each criterion has a result
  - Given the record
  - When a reader takes the skills check, the trusted merge block, the untrusted merge run, and the stale record
  - Then each row reads `not verified` and names its evidence
- [ ] AC-2: the record states the trial evidence
  - Given the record
  - When a reader looks for the trial
  - Then it names the hook trust, the P0 to P4 run, and the usage-limit stop
  - And it says no hook refusal is on file
- [ ] AC-3: the overview names the open work
  - Given `docs/architecture-overview.md`
  - When a reader reads the Codex e2e paragraph
  - Then it says no real run has verified the criteria and a later build runs it

## Dependencies
- none
