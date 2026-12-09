---
title: "Requirement: REQ-015 - A step still writes inside its worktree and its scratch folders"
summary: "gate-write passes a write inside the worktree, the step temp folder, the control folder, and system temp, and keeps the design checks inside the worktree."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-015 - A step still writes inside its worktree and its scratch folders

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-008
**Priority:** must-have

## User Story

As a coordinator, I get a `gate-write` that refuses nothing a step needs, so that the worktree rule stops only writes outside the step. (0000839)

## Functional Requirements
- A target inside the worktree gets the existing checks in order: the sentinel, the doc manifest, the permitted paths, and the component paths.
- A target below `RAVINTIO_STEP_TMP`, `RAVINTIO_INITIATIVE_CONTROL`, `os.tmpdir()`, `/tmp/`, `/private/tmp/`, `/var/folders/`, or `/dev/` passes the new rule.
- The hook compares real paths, so `/tmp` and `/private/tmp` match on macOS.
- The allowed list names no other folder.

## Acceptance Criteria
- [ ] AC-1: A worktree write still passes
  - Given a step session whose design lists `docs/`
  - When a `Write` call targets `{worktree}/docs/about.md`
  - Then the hook exits 0
- [ ] AC-2: Scratch and control targets pass
  - Given the same session with `RAVINTIO_STEP_TMP` and `RAVINTIO_INITIATIVE_CONTROL` set
  - When a Bash call redirects to a file in each folder, to `/dev/null`, and to a file in `/tmp`
  - Then the hook exits 0 for each command
- [ ] AC-3: A worktree path outside the design is still blocked
  - Given the same session whose design omits `scripts/`
  - When a `Write` call targets `{worktree}/scripts/a.mjs`
  - Then the hook exits 2 with the existing component path message

## Bypass forms

The allowed list is the form that could widen the rule. Each row below has one criterion.

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | REQ-012 AC-2 |
| `case` pattern | REQ-013 AC-1 |
| Redirect | AC-2 |
| Brace group | REQ-013 AC-2 |
| A folder that only shares a prefix with an allowed folder, such as `/tmpx` | AC-2 (a suite adds the case) |

## Dependencies
- REQ-011 sets the rule.
