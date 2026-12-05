---
title: "Changelog: 0000743-implement-preflight-and-linters"
summary: "P2 runs the test pre-flight after a new test file and lints before each unit commit."
status: "active"
version: "0.1.0"
---
# Changelog (0000743-implement-preflight-and-linters, 5 Dec 2026)

**Feature:** Implement runs the pre-flight and linters
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- After P2 adds a file under a `tests/` folder, it runs the pre-flight check of the test runner.
- Before each unit commit, P2 runs the lint and format commands of the stack declaration.
- P2 fixes each finding, then writes a `Lint:` line in the build log.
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
