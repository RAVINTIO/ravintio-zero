---
title: "Feature Brief - Suite fixes"
summary: "Seven backlog entries about test suites that fail or pass for the wrong reason."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Suite fixes

**Feature ID:** 0000901-suite-fixes

## Business Goal

Several suites fail in a step worktree, or pass with nothing to check. Each false result costs a rerun or hides a fault.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Rename suite scope (0000760, 0000767) | As a step session, I run the full suite in a worktree, so that scratch copies don't fail it | should-have | 1 |
| Handoff suite alone (0000761) | As a step session, I run the handoff suite alone, so that it passes as under the runner | could-have | 1 |
| Repo root by git (0000663) | As a maintainer, I run either test tree, so that each suite reads the real repo root | could-have | 1 |
| One scan cap (0000666) | As a maintainer, I change the scan cap in one place, so that one edit is enough | could-have | 1 |
| Worktree guard suite (0000875) | As a maintainer, I run a clean clone, so that the guard suite passes under system temp | could-have | 1 |
| Test impact causes (0000797) | As a planner, I read the scan, so that fixtures match real records and restart paths | should-have | 1 |

## Scope Boundaries

### In Scope
- Suite, helper, and scan text changes in both pack trees

### Out of Scope
- Any change to a hook or a guard
- The skill line cap literal in other suites

### Deferred
- Nothing deferred

## Stack

| Concern | Decision |
|---------|----------|
| Language | Bash and Node |
| Testing | pack suites under `ravintio-zero/tests/` |
| CI | GitHub Actions |
| Build target | local |

## Acceptance Criteria

- [ ] With an old-name file under `.t/`, the rename suite passes.
- [ ] With `RAVINTIO_TEMP_PATH_LIMIT` unset and a long temp path, the handoff suite passes.
- [ ] No suite sets a path from `$ZERO_DIR/..`, and a guard suite fails on one.
- [ ] Seven suites read the scan cap from one helper, and a guard suite fails on a literal cap.
- [ ] The worktree guard suite passes when its repo sits under a system temp folder.
- [ ] The scan asks for a template fixture and a case for each decision path, within 25 lines.
