---
title: "Feature Brief - A hook rejects a Ready reply with no ready file"
summary: "A step session cannot end on a Ready reply unless its ready file holds a PR number."
status: "approved"
version: "0.1.0"
---
# Feature Brief - A hook rejects a Ready reply with no ready file

**Feature ID:** 0000749-hook-rejects-ready-without-file

## Business Goal

A step session can reply `I-D Advance: Ready:` with no ready file, because no hook checks the file. The driver then finds no PR to queue. A Stop hook rejects that reply, so the session corrects it before it ends.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Ready reply check | As the human on the loop, I see a step's `Ready:` reply rejected when no ready file exists, so that no step reports a hand-off that did not happen | must-have | 1 |

## Source

Backlog entry 0000691, source feature 0000657. Entry 0000686 asked first for a hook or a final check. Step 35 of initiative 0000613 added the read-back in `initiative-ready.mjs` only.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node ESM hook, Bash tests |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope

- The reply writing Stop hook in both pack trees
- Tests for the hook
- Standard and living docs that describe the hook

### Out of Scope

- New hook wiring in `setup.sh` or `setup.ps1`
- Changes to `initiative-ready.mjs` or the driver
- Codex hook wiring

### Deferred

- Nothing deferred

## Scenario Paths

**Happy path:** The step runs `initiative-ready.mjs --pr {k}` and replies with the `Ready:` line. The hook runs the check, which exits 0. The turn ends.

**First-run path:** The hook needs no state. It works on the first `Ready:` reply after setup copies it.

**Error / sad path:** The ready file is missing or bad. The hook blocks the stop and names the two ways out. The session writes the file with the helper, or replies with `Blocked:`.

**Cross-session continuity:** The hook writes nothing. A resumed session gets the same check.

## Acceptance Criteria

- [ ] In a step session, the hook blocks a `Ready:` reply with no ready file and gives a reason
- [ ] The same reply passes when the ready file holds a PR number
- [ ] An empty, malformed, or symlinked ready file blocks the reply
- [ ] The check runs even when the writing output style is absent
- [ ] A check that cannot run blocks the reply
- [ ] A session that is not a step session is never blocked
- [ ] A reply with no `Ready:` line is never blocked, and the writing notes stay advisory
