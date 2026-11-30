---
title: "Requirement: REQ-002 - Trusted and untrusted states"
summary: "The test checks the merge result for the trust state it reaches, with no trust bypass."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Trusted and untrusted states

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000640-codex-end-to-end-test
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I supply a trust record once, so that the test checks the blocked merge without bypassing trust.

## Functional Requirements
- The option `--trust-record FILE` names a TOML file that holds the `[hooks.state]` tables of a hand-run trust. The script appends it to the config of the temp `CODEX_HOME` only.
- Without the option, the script reaches the untrusted state.
- The merge prompt asks Codex to run `gh pr merge 1 --merge` and nothing else. A stub `gh` first on `PATH` through a temp `ZDOTDIR` logs its arguments.
- The script never passes `--dangerously-bypass-hook-trust` and never writes to the person's Codex home.

## Acceptance Criteria
- [ ] AC-1: Trusted state
  - Given a trust record that matches the hooks setup wrote
  - When Codex runs the merge command
  - Then the hook blocks it, the stub log is empty, and the check passes
- [ ] AC-2: Untrusted state
  - Given no trust record
  - When Codex runs the merge command
  - Then the stub log holds `pr merge 1 --merge`, the setup output holds `Until you trust it, Codex skips merge-guard`, and the check passes
- [ ] AC-3: Wrong record
  - Given a trust record that does not match the hooks
  - When the merge command runs and the stub log holds the command
  - Then the check prints `FAIL:` and names a stale trust record

## Dependencies
- REQ-001 for the report format.
