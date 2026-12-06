---
title: "Changelog: 0000743-implement-preflight-and-linters"
summary: "P2 runs the test pre-flight after a new test file. It also lints before each unit commit."
status: "active"
version: "0.1.0"
---
# Changelog (0000743-implement-preflight-and-linters, 5 Dec 2026)

**Feature:** Implement runs the pre-flight and linters
**Version:** set by the merge queue at merge
**PR:** 318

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

- The flow doc item needed two fixes. The docs edit pass split it into two sentences, and a base merge pushed the doc past its word limit.
- Parallel steps took the same backlog ids twice, so the plan skill entry of this step is now 0000786.
- A second base merge passed the skill line cap by one, so one anchor line joined its bullet.
- `id-collisions.mjs` has no command, so the step called its exported function.

## Validation results

- A clean-clone run passed 595 feature suites and 19 regression suites.
- The security review found one medium and one low finding. The risk register accepts both.
- The step filed backlog entries 0000785, 0000786, and 0000787.

## Skipped phases

None.
