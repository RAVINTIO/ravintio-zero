---
title: "Feature Brief - Verify the Codex setup with a real run"
summary: "Records the human pass on the Codex real run. Four criteria of entry 0000699 stay not verified and move to entry 0000846."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Verify the Codex setup with a real run

**Feature ID:** 0000752-codex-real-run

## Business Goal

Entry 0000699 asks for a real Codex run against `codex-setup-e2e.sh`. On 2026-12-06 the human passed the step on trial evidence and deferred the real run. This feature records that outcome, so the run record states which criteria hold and which do not.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Codex run record | As a pack maintainer, I read which Codex criteria hold and which stay open, so that no one treats an unverified hook as verified | should-have | 1 |

## Scope Boundaries

### In Scope
- A verification record for the four criteria of entry 0000699 and assumptions A-001 and A-002
- Removal of entry 0000699 from the backlog, because this step pulls it in

### Out of Scope
- A real Codex run, a model call, and a trust record
- A change to setup, a hook, a skill, or `codex-setup-e2e.sh`

### Deferred
- The real run and the fixes in entries 0000845 and 0000846. They block any claim that the Codex hooks refuse a merge.

## Constraints and Assumptions

### Constraints
- The human decision of 2026-12-06 makes no model call.

### Assumptions
- The trial evidence in the build log is accurate, because the human ran the trial.

## Scenario Paths

**Happy path:** The record lists each criterion as not verified, with the trial evidence beside it.

> The record names the evidence and the open entry for each criterion.

**First-run path:** Not applicable. The step writes records only.

**Error / sad path:** A reader mistakes a trial for a hook refusal. The record states that no refusal is on file.

**Cross-session continuity:** The records live in `plan/`, so a session change loses nothing.

## Acceptance Criteria

- [ ] The verification record marks AC-1 to AC-3 of REQ-002 and AC-2 of REQ-001 as not verified.
- [ ] The record states the trial evidence and the usage-limit stop.
- [ ] Entry 0000699 leaves the backlog and entry 0000846 holds the open work.
