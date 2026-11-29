---
title: "Requirement: REQ-002 - Merge-guard pin suite ignores a stale ref"
summary: "The merge-guard pin suite no longer diffs the hook against a historic branch unless the maintainer asks."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Merge-guard pin suite ignores a stale ref

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000625-clean-clone-suite-gaps
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I want three suites to pass or skip in a clean clone, so that P3 shows no `new:` failure.

## Functional Requirements
- AC-3 of `test-0000318-req-004-merge-guard-pinned.sh` diffs `merge-guard.mjs` against a base ref only if `PIN_BASE_REF` has a value.
- If `PIN_BASE_REF` is empty, AC-3 prints a `SKIP:` line that names the reason. The reason says the hook changed after the historic branch and names `PIN_BASE_REF`.
- AC-1 and AC-2 keep their checks, so the suite still pins what the hook allows and blocks.
- If `PIN_BASE_REF` names a ref that does not exist, AC-3 skips as it does today.

## Acceptance Criteria
- [ ] AC-1: Stale ref in a clone
  - Given a git repo that holds `origin/initiative/0000312-guards-history-and-test-noise` with an older `merge-guard.mjs`
  - When the suite runs with `PIN_BASE_REF` and `MERGE_GUARD` unset
  - Then it exits 0, prints no `FAIL:` line, and prints a `SKIP:` line for AC-3
- [ ] AC-2: A widened hook still fails
  - Given a copy of `merge-guard.mjs` that allows `gh pr merge 12 --merge`
  - When the suite runs with `MERGE_GUARD` set to that copy
  - Then it prints a `FAIL:` line for the `--merge` check

## Dependencies
- `ravintio-zero/hooks/enforcement/merge-guard.mjs`, which this requirement leaves unchanged
