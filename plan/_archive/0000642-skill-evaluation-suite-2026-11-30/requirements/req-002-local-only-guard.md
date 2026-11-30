---
title: "Requirement: REQ-002 - Local-only guard"
summary: "The runner refuses to run in CI and refuses to spend model calls until the maintainer passes --yes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Local-only guard

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000642-skill-evaluation-suite
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I run the suite on request on my machine, so that CI spends no model calls.

## Functional Requirements
- If the environment sets `CI` or `GITHUB_ACTIONS` to a non-empty value, the runner prints a refusal and exits 2 before it starts any command.
- If the maintainer omits `--yes`, the runner prints the brief count and the cost warning, then exits 2 before it starts any command.
- The runner reads no credential and writes none. It passes the environment through unchanged.
- The pack adds no workflow job that runs the runner.

## Acceptance Criteria
- [ ] AC-1: CI refusal
  - Given `CI=true` in the environment and a stub that records each call
  - When the runner runs with `--yes`
  - Then the exit code is 2 and the stub recorded no call
- [ ] AC-2: Confirmation needed
  - Given a stub that records each call
  - When the runner runs without `--yes`
  - Then the output names the brief count, the exit code is 2, and the stub recorded no call
- [ ] AC-3: No workflow runs it
  - Given the workflow files in `.github/workflows/`
  - When the test searches them for `eval-run`
  - Then it finds no match

## Dependencies
- REQ-001
