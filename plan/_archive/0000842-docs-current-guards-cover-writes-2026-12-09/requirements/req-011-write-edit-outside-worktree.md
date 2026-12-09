---
title: "Requirement: REQ-011 - gate-write refuses a Write or Edit outside the step's worktree"
summary: "In a step session, gate-write refuses a Write or Edit whose resolved path lies outside the worktree, and names the worktree and the path."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-011 - gate-write refuses a Write or Edit outside the step's worktree

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Source:** US-008
**Priority:** must-have

## User Story

As a coordinator, I get a `gate-write` that refuses a step's Write or Edit outside its worktree. A step then never changes a file that another session owns. (0000839)

## Functional Requirements
- A session is a step session when `RAVINTIO_INITIATIVE_STEP` is `1`. The worktree is the real path of the call's `cwd`.
- For a `Write` or `Edit` call, the hook resolves `file_path` or `path` with `realpath`, or with the nearest existing parent for a new file.
- If the real path lies outside the worktree and outside the allowed targets in REQ-015, the hook exits 2.
- The refusal names the worktree and the resolved path, and points to `hook-enforcement.md`.
- This rule only adds a refusal. A target that the hook refuses today stays refused.

## Acceptance Criteria
- [ ] AC-1: The hook refuses an absolute main-tree path
  - Given a step session with `cwd` set to a worktree and `RAVINTIO_INITIATIVE_STEP=1`
  - When a `Write` call targets `{main tree}/plan/_archive/x/build-report.md`
  - Then the hook exits 2 and the message names the worktree and the path
- [ ] AC-2: The hook refuses a `..` traversal
  - Given the same session
  - When an `Edit` call targets `../../../docs/about.md` relative to the worktree
  - Then the hook exits 2 and the message names the resolved path
- [ ] AC-3: The hook refuses a symlink out of the worktree
  - Given a link inside the worktree that points into the main tree
  - When a `Write` call targets a file below the link
  - Then the hook exits 2 and the message names the real path

## Bypass forms

The Write and Edit tools take one path, so the shell forms do not apply. REQ-012, REQ-013, and REQ-014 cover them.

| Form | Acceptance criterion |
|------|----------------------|
| Parentheses, such as a subshell | Not read by Write or Edit. See REQ-012 AC-2. |
| `case` pattern | Not read by Write or Edit. See REQ-013 AC-1. |
| Redirect | Not read by Write or Edit. See REQ-012 AC-1. |
| Brace group | Not read by Write or Edit. See REQ-013 AC-2. |
| `..` traversal | AC-2 |
| Symlink out of the worktree | AC-3 |
| Absolute path | AC-1 |

## Dependencies
- REQ-015 defines the allowed targets.
