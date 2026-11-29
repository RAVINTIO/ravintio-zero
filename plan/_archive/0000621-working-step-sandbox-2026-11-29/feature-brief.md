---
title: "Feature Brief - Opt-in step sandbox tested live"
summary: "The driver can run step sessions in the Claude Code sandbox when RAVINTIO_STEP_SANDBOX=1, and a live probe proves the settings work."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Opt-in step sandbox tested live

**Feature ID:** 0000621-working-step-sandbox

> Built from backlog entry 0000611 by initiative 0000613, step 8. Initiative `draft-accepted (initiative)` replaces the human confirmation.

## Business Goal

Step sessions write anywhere the user can, since PR #256 removed the sandbox. Step 38 of initiative 0000544 added the sandbox to limit that risk, but it blocked `git push` over SSH and `mktemp -d`. The step brings the sandbox back behind a setting and proves the settings work with a live probe before anyone turns it on.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Opt-in sandbox settings | As a maintainer, I set `RAVINTIO_STEP_SANDBOX=1`, so that the driver runs each step session in the sandbox with the access a step needs. | must-have | 1 |
| Default off | As a maintainer, I leave the setting unset, so that the driver passes no `--settings` and steps behave as they do today. | must-have | 1 |
| Live probe | As a maintainer, I run a probe script, so that I see push, `mktemp`, and blocked-write results for the installed Claude Code version. | must-have | 1 |
| Blocked write stops the step | As a maintainer, I rely on a step that stops with a `Blocked:` line that names the path, so that no step carries on with an empty path. | must-have | 1 |
| ADR record | As a maintainer, I read the ADR-0352 revision, so that I know the probe result and the supported versions. | should-have | 1 |

## Waves

One wave. Every feature ships together.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Driver `initiative-run.mjs`, the new probe script, tests, ADR-0352, and roadmap standards |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| none | ravintio-zero | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| driver | `claude -p` | CLI argument `--settings` | JSON with `sandbox` keys for the network host, the SSH agent socket, and the write folders |
| probe script | `claude -p` and `github.com` | CLI and git over SSH | One result line per check |

## Stack

| Concern | Decision |
|---------|----------|
| Language | JavaScript (Node ES modules) and bash |
| Runtime | Node |
| Framework | none |
| Frontend | none |
| Database | none |
| ORM | none |
| Testing | Bash suites under `ravintio-zero/tests/` with a stub `claude` |
| IaC | none |
| Cloud | none |
| Compute | local |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- `RAVINTIO_STEP_SANDBOX=1` makes the driver pass `--settings` with the sandbox on. Unset or any other value passes none.
- The settings name the network host `github.com`, the SSH agent socket, the step temp folder `.t`, the worktree, its git folder, and the control folder.
- A probe script `ravintio-zero/scripts/step-sandbox-probe.mjs` that runs a real `claude -p` session.
- A step prompt line that tells a sandboxed session to stop with `Blocked:` and name the path when a write outside the allowed paths fails.
- Driver tests with a stub `claude`.
- An ADR-0352 revision, roadmap standards text, and the driver header comment.

### Out of Scope
- Turning the sandbox on by default.
- A nightly job for the probe.
- Changes to `merge-guard` or any other hook.

### Deferred
- A default-on sandbox. It waits until the probe passes on each supported Claude Code version.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Default behaviour | With the setting off, the `claude` argument list equals today's list | Driver test compares the arguments |
| Probe cost | One probe run finishes in 5 minutes or less | Probe prints its wall clock |

## Constraints and Assumptions

### Constraints
- The probe may push only a throwaway branch `probe/{feature-id}` and deletes it in the same run.
- No credential enters a file, a log, or the build log.

### Assumptions
- Claude Code `2.1.332` supports sandbox keys for network hosts and Unix sockets. The probe tests this.

## Scenario Paths

**Happy path:** The maintainer sets `RAVINTIO_STEP_SANDBOX=1` and starts the driver. Each step session runs in the sandbox, pushes over SSH, makes temp folders under `.t`, and ships.

> The maintainer runs the probe, reads three passing lines and one expected block, and then sets the variable.

**First-run path:** No probe has run on this machine.

> The driver stays off by default. The probe script runs by hand and prints its result for the installed version.

**Error / sad path:** A write outside the allowed paths fails in a sandboxed step.

> The step stops with a `Blocked:` line that names the path. It never carries on with an empty path.

**Cross-session continuity:** The driver restarts mid-step.

> The driver builds `--settings` from the worktree and the setting on each start, so a resume keeps the same access. The probe leaves no state, and it deletes its throwaway branch.

## Acceptance Criteria

- [ ] With `RAVINTIO_STEP_SANDBOX=1`, a driver test with a stub `claude` finds a `--settings` value that names `github.com`, the SSH agent socket, and the step temp folder.
- [ ] With the setting unset, the same test finds no `--settings` argument.
- [ ] The probe script prints the installed Claude Code version. It then prints one result line each for push, `mktemp`, a write to `/tmp`, and a write to the home folder.
- [ ] A sandboxed step prompt tells the session to stop with `Blocked:` and the path when an allowed write fails.
- [ ] ADR-0352 holds a revision that records the probe result.
