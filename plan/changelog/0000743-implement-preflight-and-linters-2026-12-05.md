---
title: "Changelog: 0000743-implement-preflight-and-linters"
summary: "P2 runs the test pre-flight after a new test file. It also lints before each unit commit."
status: "active"
version: "0.1.0"
---
# Changelog (0000743-implement-preflight-and-linters, 5 Dec 2026)

**Feature:** Implement runs the pre-flight and linters
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- After P2 adds a file under a `tests/` folder, it runs any pre-flight check of the test runner.
- Before each unit commit, P2 runs the lint and format commands that the stack declaration names.
- P2 fixes each finding.
- Before each unit commit, P2 also adds a `Lint:` line to the build log.
- If the declaration names no command, the `Lint:` line says `none declared`.
- The design template asks for the commands under the Engineering Layer.
- `docs/how-zero-works.md` names the lint run.
- Both pack trees gain one suite, `test-0000743-req-001-002-p2-checks.sh`.

## Why

A new test helper failed a CI shard in initiative 0000613. In another repo, lint findings reached unit commits and needed fix commits. Backlog entries 0000667 and 0000702 asked for both rules.

## Deviations

None.

## Validation results

P3 records the results.

## Skipped phases

None.
