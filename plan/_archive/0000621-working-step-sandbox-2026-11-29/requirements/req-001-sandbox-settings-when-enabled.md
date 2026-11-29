---
title: "Requirement: REQ-001 - Sandbox settings when enabled"
summary: "With RAVINTIO_STEP_SANDBOX=1 the driver passes sandbox settings to each step session."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Sandbox settings when enabled

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000621-working-step-sandbox
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I set `RAVINTIO_STEP_SANDBOX=1`, so that the driver runs each step session in the sandbox with the access a step needs.

## Functional Requirements
- The driver builds one `--settings` JSON value for each `claude -p` start and each resume.
- The value turns the sandbox on and sets `allowUnsandboxedCommands` to false.
- The value lists `github.com` in the network allowlist.
- The value lists the `SSH_AUTH_SOCK` path as an allowed Unix socket. It lists none if the variable is empty.
- The value allows writes to the step worktree, its git common folder, the control folder, and the step temp folder.

## Acceptance Criteria
- [ ] AC-1: Settings name the network host
  - Given `RAVINTIO_STEP_SANDBOX=1` and a stub `claude`
  - When the driver starts a step
  - Then the `--settings` value lists `github.com` and has `sandbox.enabled` true
- [ ] AC-2: Settings name the socket and write folders
  - Given `RAVINTIO_STEP_SANDBOX=1` and `SSH_AUTH_SOCK` set to a path
  - When the driver starts a step
  - Then the value lists that path as a Unix socket
  - And the value lists four write folders: the worktree, the git common folder, the control folder, and `.t`
- [ ] AC-3: A resume keeps the settings
  - Given `RAVINTIO_STEP_SANDBOX=1` and a step that ends its turn unmerged
  - When the driver resumes the session
  - Then the resume call passes the same `--settings` value

## Dependencies
- Step 1 (0000614) gives `RAVINTIO_STEP_TMP` and the `.t` folder.
