---
title: "Scope - Opt-in step sandbox tested live"
summary: "Defines the boundaries of the opt-in step sandbox and its live probe."
status: "active"
version: "0.1.0"
---
# Scope - Opt-in step sandbox tested live

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000621-working-step-sandbox
**Version:** 0.156.0

## In Scope

- `RAVINTIO_STEP_SANDBOX=1` makes the driver pass `--settings` with the sandbox on.
- The settings allow the network host `github.com` and the SSH agent socket.
- The settings allow writes to the worktree, its git folder, the control folder, and the step temp folder.
- Any other value of the variable, or no value, passes no `--settings`.
- A sandboxed step prompt line that tells the session to stop with `Blocked:` and the path when an allowed write fails.
- A probe script, `ravintio-zero/scripts/step-sandbox-probe.mjs`, that runs a real `claude -p` session and prints one result line per check.
- Driver tests and probe tests with a stub `claude`.
- One live probe run in this step. It pushes and deletes `probe/0000621-working-step-sandbox`.
- An ADR-0352 revision, the roadmap standards rule, the architecture overview, and the driver header comment.

## Out of Scope

- A default-on sandbox.
- A nightly job for the probe.
- Any change to a hook, including `merge-guard` and `gate-write`.
- Any change to the temp folder logic from step 1.

## Deferred

- A default-on sandbox. It stays blocked until the probe passes on each supported Claude Code version.
- A probe run for each supported Claude Code version. This step records only the installed version.
