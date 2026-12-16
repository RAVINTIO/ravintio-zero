---
title: "Requirement: REQ-001 - weighted shards"
summary: "Both runners split suites into shards by recorded weight."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - weighted shards

**Feature:** 0000902-powershell-suites-and-ci-duration
**Source:** US-001
**Priority:** must-have

## User Story

As a contributor, I get a CI result within 420 seconds, so that I wait less.

## Functional Requirements

- Both runners split suites as ADR-0413 states.
- `tests/shard-weights.tsv` and `tests/shard-weights-windows.tsv` hold times from at least three green CI runs.

## Acceptance Criteria

- [ ] AC-1: weighted split
  - Given a weights file
  - When each shard of n runs
  - Then each suite runs in exactly one shard, heaviest suites first placed
- [ ] AC-2: no file or bad line
  - Given no weights file, or a line with no whole number
  - When a shard runs
  - Then that suite takes the default weight, and the runner skips no suite
- [ ] AC-3: CI duration
  - Given several green CI runs
  - When the governance table reads them
  - Then each run takes 420 seconds or less, and the Windows shards finish within 60 seconds

## Input Validation

- [ ] Input source: the weights files
- [ ] Allowed character pattern: a suite name `[A-Za-z0-9._-]`, then whitespace and digits
- [ ] maximum length: 200 characters for a line, and the runner ignores a longer line
- [ ] Numeric range: 1 to 99999 seconds
- [ ] Failure behaviour: the runner uses the default weight
- [ ] Logging policy: the runner logs no raw line
