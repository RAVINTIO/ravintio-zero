---
title: "Requirement: REQ-004 - Codex real run options"
summary: "The end-to-end script proves each trust state with one model call."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Codex real run options

**Source:** US-003
**Priority:** must-have

## User Story

As a Codex user, I run the end-to-end script, so that I see each trust state for one model call.

## Functional Requirements
- `--merge-only` skips the skill name check, so a run makes one model call.
- `--stale-hooks` needs `--trust-record`. It changes a wired hook after setup, and expects the merge to run.
- P3 waits for the human before any model call.

## Acceptance Criteria
- [ ] AC-1: one call
  - Given a fake `codex` that logs each call
  - When the script runs with `--merge-only`
  - Then the log holds one call
- [ ] AC-2: stale without a record
  - Given no trust record
  - When the script runs with `--stale-hooks`
  - Then it exits 1 before any call
- [ ] AC-3: real run
  - Given a trust record that the human made
  - When the script runs with the record, and again without it
  - Then both runs exit 0

## Dependencies
- The human creates the trust record and approves the model calls.
