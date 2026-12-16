# Security Report - Doc trigger guards

**Feature:** 0000900-doc-trigger-guards
**Version:** 0.228.0

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | injection | ravintio-zero | `check-reply-writing.mjs` compares a number only after `PR` or `#`. A claim such as `pull request 9` passes. | The driver reads the number from the ready file | accepted |
| S-002 | low | injection | ravintio-zero | `runCheck` in `docs-check.mjs` prints raw file names. The exit code stays correct. | Backlog entry 0000928 | open |
| S-003 | informational | injection | ravintio-zero | The `shown` helper in `docs-check.mjs` keeps bidirectional text controls | None, because they add no line | accepted |

## Checks by area

- Injection points: `ship` escapes control characters and line breaks in each name it prints.
- Regular expressions: `CLAIM_TAIL_RE` and `CLAIMED_PR_RE` have no nested repeat, so the input cannot force long backtracking.
- Command use: `git` runs with an argument array in `docs-check.mjs`, with no shell.
- Credential handling: the change reads and writes no secret.
- Path traversal: the manifest paths come from `git ls-tree` under `docs/manifest`.
- Data exposure: each block reason holds constant text and quotes no reply.

## Dependency Audit

The step adds no dependency.

## Risk register

| Risk | State |
|------|-------|
| R-001 | open |
| R-002 | accepted |
| R-003 | accepted, see S-001 |
