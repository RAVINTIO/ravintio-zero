---
title: "Requirement: REQ-003 - Suite reuse"
summary: "P3 reuses the P2 full suite run when the tested tree has not moved."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Suite reuse

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000747-ship-order-and-suite-reuse
**Source:** US-003
**Priority:** should-have

## User Story

As a step agent, I reuse the P2 suite run in P3, so that the step saves a run.

## Functional Requirements

- `clean-clone-test.mjs` prints `clean-clone-test: head {sha} command {JSON array}` to stdout before the command runs.
- It prints `clean-clone-test: exit {code}` to stderr after the command ends.
- If a signal ends the command, that line reads `clean-clone-test: exit signal {name}`.
- `suite-reuse.mjs check {output}` exits 0 and prints `reuse: {sha}` only if every condition in AC-2 holds.
- In every other case it exits 1 and prints `run: {reason}`. Bad usage exits 2.
- The implement skill runs its full suite in a clean clone and logs `Suite output: {path}`.
- The validate skill skips its full run only on exit 0, then runs the baseline check on the same file.

## Acceptance Criteria

- [ ] AC-1: the clone run names what it tested
  - Given a repository with a commit
  - When `clean-clone-test.mjs` runs a command
  - Then stdout starts with the head line, after any `OS gap:` line
  - And stderr ends with the exit line
- [ ] AC-2: P3 reuses only a matching, finished run
  - Given a saved output with a head line, the command `sh -c {baseline command}`, a `Feature suites:` line, and an exit line
  - And the exit code is 0, or it is 1 and the output lists a failed suite
  - And no line shows that the run covered one shard only
  - And the exit line is last, or only a host trailer with the same code follows it
  - When no tracked file, untracked file, or `HEAD` entry outside `plan/current/` differs from the head commit
  - Then the script exits 0
  - But a missing or false condition, or an added, renamed, or deleted file, makes it exit 1
- [ ] AC-3: the skills use the check
  - Given the implement and validate skills in both pack trees
  - When a reader reads `implement-full-suite-once` and `p3-suite-reuse`
  - Then P2 names the clean clone and the `Suite output:` line
  - And P3 reuses the run only on exit 0

## Dependencies

- REQ-002 edits the same validate skill file

## Input Validation

- [ ] Input source: a saved suite output file, named by path
- [ ] Allowed character pattern: the head line must match a hex commit id and a JSON array of strings
- [ ] Maximum length: the script reads files of 50 MB or less
- [ ] Failure behaviour: exit 1, so the suite runs again
- [ ] Logging policy: the script never prints lines from the output file
