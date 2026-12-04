---
title: "Requirement: REQ-002 - Convert or list each existing hit"
summary: "The change converts each existing hit or lists it as reviewed with a reason."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Convert or list each existing hit

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000639-grep-q-pipefail-check
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I read the existing suites, so that the change converts each hit or lists it as reviewed with a reason.

## Functional Requirements
- For each hit, the change drops `q` from the `grep` option cluster and sends the output to `/dev/null`. The `grep` then reads all its input, so the writer never gets SIGPIPE.
- A hit that the conversion cannot make safely goes in the reviewed list with a reason.
- The change edits `src/ravintio-zero/tests/` and mirrors each edit to `ravintio-zero/tests/`.
- A converted suite gives the same pass and fail counts as before.

## Acceptance Criteria
- [ ] AC-1: no unreviewed hit
  - Given the converted suites
  - When the style test scans both trees
  - Then the scan lists no hit outside the reviewed list
- [ ] AC-2: same result
  - Given a converted suite
  - When the suite runs solo before and after the change
  - Then it gives the same pass and fail counts
- [ ] AC-3: trees match
  - Given both test trees
  - When `sync-installed.mjs --check` runs
  - Then it exits 0

## Dependencies
- REQ-001 supplies the scan.
