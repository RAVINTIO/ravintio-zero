# Execution Plan - Opt-in step sandbox tested live

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000621-working-step-sandbox
**Version:** 0.156.0
**Status:** active

## Active Skills

| Skill | Scope | Purpose |
|-------|-------|---------|
| none | plan | No capability skill applies |

## Functional Requirements Directory

Functional requirements are split into individual files, one user story per file, at `plan/current/requirements/`.

| File | Requirement |
|------|------------|
| [req-001-sandbox-settings-when-enabled.md](requirements/req-001-sandbox-settings-when-enabled.md) | With `RAVINTIO_STEP_SANDBOX=1` the driver passes sandbox settings |
| [req-002-default-off.md](requirements/req-002-default-off.md) | Unset or another value passes no `--settings` |
| [req-003-live-probe.md](requirements/req-003-live-probe.md) | A probe script reports push, `mktemp`, and blocked-write results |
| [req-004-blocked-write-line.md](requirements/req-004-blocked-write-line.md) | A sandboxed prompt tells the session to stop with `Blocked:` and the path |
| [req-005-no-live-control-writes.md](requirements/req-005-no-live-control-writes.md) | Suites never write to the live control folder (queue item `step-8-control-leak`) |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | With the flag off, the `claude` arguments equal today's arguments | 0 differences | The REQ-002 driver test compares the argument list |
| NFR-002 | Performance | One probe run finishes quickly | 300 seconds or less | The probe prints its wall clock |
| NFR-003 | Security | The probe prints no socket path, key, or token | 0 matches | The REQ-003 AC-3 test searches the output |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature owns no data.

## Component Interactions

```mermaid
flowchart LR
    D[driver initiative-run.mjs] -->|--settings| C[claude -p step session]
    P[probe step-sandbox-probe.mjs] -->|--settings| C
    D --> S[step-sandbox-settings.mjs]
    P --> S
    C -->|git push over SSH| G[github.com]
```

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Pack file edit (`initiative-run.mjs`, `roadmap-standards.md`) | `test-0000493-req-004-handoff-text.sh` | U1, U4 |
| Prose rewrite (`driver-private-step-temp` sentence "It passes no sandbox settings") | `test-0000583-req-001-private-step-temp.sh` pins no `--settings` with the flag unset. The edit keeps that true. | U1, U4 |
| New test file | `test-0000164-req-008`, `run-tests.sh`, `run-tests.ps1` | U1, U2 |
| Pack content (new script) | `test-0000042-req-010-pack-wording-allowlist.sh` | U2 |
| Backlog entry id (0000611 pulled in) | none found | U1 |
| Output order | `scheduler-fixture.sh` stub prints `SETTINGS=` from `--settings`. The new tests reuse it. | U1 |
| Regression copies | none found in `ravintio-zero/tests/regression/` | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `ravintio-zero/scripts/initiative-run.mjs` | 61cf2a00 | U1 |
| `src/ravintio-zero/scripts/initiative-run.mjs` | 61cf2a00 | U1 |
| `ravintio-zero/scripts/step-sandbox-settings.mjs` | new | U1 |
| `ravintio-zero/scripts/step-sandbox-probe.mjs` | new | U2 |
| `ravintio-zero/tests/test-0000621-req-001-sandbox-settings.sh` | new | U1 |
| `ravintio-zero/tests/test-0000621-req-002-default-off.sh` | new | U1 |
| `ravintio-zero/tests/test-0000621-req-003-probe.sh` | new | U2 |
| `ravintio-zero/tests/test-0000621-req-004-blocked-line.sh` | new | U1 |
| `docs/adr/0352-step-sessions-use-a-private-temp-folder.md` | 61cf2a00 | U3 |
| `ravintio-zero/standards/roadmap-standards.md` | 61cf2a00 | U4 |
| U5 | U4 | `ravintio-zero/tests/run-tests.sh`, `ravintio-zero/tests/helpers/sandbox-serial.sh`, `ravintio-zero/tests/test-0000621-req-005-no-live-control-writes.sh`, and the `src/ravintio-zero/` mirrors | 5 | Queue item. Clears the initiative variables for the suites. It follows U4 because it came from the coordinator after P2 | none |
| `docs/architecture-overview.md` | 61cf2a00 | U4 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `ravintio-zero/scripts/step-sandbox-settings.mjs`, `ravintio-zero/scripts/initiative-run.mjs`, three `test-0000621` suites, and the `src/ravintio-zero/` mirrors | 1 | Settings builder, driver wiring, and the REQ-001, REQ-002, REQ-004 tests. The probe imports the builder | none |
| U2 | U1 | `ravintio-zero/scripts/step-sandbox-probe.mjs`, `test-0000621-req-003-probe.sh`, and the mirrors | 2 | Probe script and REQ-003 test. Imports the builder from U1 | none |
| U3 | U2 | `docs/adr/0352-step-sessions-use-a-private-temp-folder.md` | 3 | Live probe run and ADR-0352 revision. The revision records the probe result | git:origin probe branch |
| U4 | U3 | `ravintio-zero/standards/roadmap-standards.md`, `docs/architecture-overview.md`, and the `src/ravintio-zero/` mirror of the standards | 4 | Living docs. The text states the probe result from U3 | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Claude Code 2.1.332 accepts `network.allowedDomains` and `network.allowUnixSockets` in `--settings` | The probe fails and the sandbox ships off by default |
| A-002 | `SSH_AUTH_SOCK` names the agent socket in a step session | Push fails in the sandbox and the probe reports it |

## Open Questions

None.
