# Execution Plan - Optional local web console

> Every requirement traces to a user story in `design.md`.

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000641-local-web-console
**Version:** 0.183.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-status-reader.md](requirements/req-001-status-reader.md) | Console status matches the status script |
| [req-002-detail-log-queue.md](requirements/req-002-detail-log-queue.md) | Step detail, log tail, events, and queue |
| [req-003-server-security.md](requirements/req-003-server-security.md) | Token, Origin check, and loopback bind |
| [req-004-pause-and-driver.md](requirements/req-004-pause-and-driver.md) | Pause, cancel, driver start and stop |
| [req-005-queue-controls.md](requirements/req-005-queue-controls.md) | Queue an item, drain a step, no other controls |
| [req-006-modes-and-health.md](requirements/req-006-modes-and-health.md) | Read-only mode, gated run view, health |
| [req-007-docs.md](requirements/req-007-docs.md) | Docs and ADR |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | Network exposure | Loopback address only | Test reads the bound address |
| NFR-002 | Performance | Status request time | Under 1 second on a fixture repo | Test times one request |
| NFR-003 | Efficiency | GitHub polling | At most 1 `gh` poll a minute | Test counts fake `gh` calls |
| NFR-004 | Dependencies | New runtime packages | 0 | No change to package files |

## API Summary

The server has no OpenAPI file. It serves one local page, so the routes stay internal. Every route needs the token.

| Method | Path | Description | Feature |
|--------|------|-------------|---------|
| GET | / | The static page | US-001 |
| GET | /api/status | Driver, counts, steps, stops, or the gated run | US-001 |
| GET | /api/step/{n} | Step detail and log tail | US-001 |
| GET | /api/events | Server-sent events | US-001 |
| GET | /api/queue | Queue items and PR CI state | US-001 |
| GET | /api/health | Disk space and worktree sizes | US-001 |
| POST | /api/pause | Request a pause | US-002 |
| POST | /api/pause/cancel | Remove the pause request | US-002 |
| POST | /api/driver/start | Start the driver when no lock exists | US-002 |
| POST | /api/driver/stop | Signal the lock pid, with confirm | US-002 |
| POST | /api/queue | Write a queue item | US-002 |
| POST | /api/queue/drain | Drain a step's items | US-002 |

## Data Model Summary

The console owns no data. It reads files that the driver and the steps own.

| Entity | Owner Component | Key Fields | Relationships |
|--------|----------------|------------|--------------|
| Queue item | ravintio-zero | name, step, destination | Written by the console, read by the step |
| Pause request | ravintio-zero | file exists | Written by the console, read by the driver |

## Component Interactions

```mermaid
flowchart LR
    B[Browser] -->|HTTP and SSE, token| S[console-server]
    S --> R[console-read]
    S --> C[console-control]
    R -->|reads files| P[plan driver files]
    C -->|runs scripts| D[initiative scripts]
```

## Test impact

<!-- rule: piv-template-test-impact-table -->
| Cause | Test | Unit |
|-------|------|------|
| Output order: `initiative-status.mjs` edit | test-0000450-req-001-status-script.sh, test-0000450-req-004-report-format.sh | U1 |
| Output order: `initiative-status.mjs` edit | test-0000625-req-003-repo-root.sh, test-0000581-req-001-004-cleanup-script.sh | U1 |
| Pack file edit | test-0000493-req-004-handoff-text.sh | U1, U4 |
| New test file | test-0000164-req-008-no-process-substitution-loops.sh, `run-tests.sh`, `run-tests.ps1`, and the same file under `src/ravintio-zero/tests/` | U1, U2, U3, U4 |
| Pack content | test-0000042-req-010-pack-wording-allowlist.sh, test-0000042-req-009-pack-identifiers.sh | U1, U2, U3, U4 |
| New scripts that signal a process | test-0000583-req-003-nothing-deleted-outside-repo.sh | U2 |
| Driver files stay | test-0000314-req-002-driver-files-stay.sh | U2 |
| Anchor edit | none found | U4 |
| Backlog entry id | none found | U4 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| ravintio-zero/scripts/initiative-status.mjs | 37803090 | U1 |
| ravintio-zero/scripts/console-read.mjs | new | U1 |
| ravintio-zero/scripts/console-control.mjs | new | U2 |
| ravintio-zero/scripts/console-server.mjs | new | U3 |
| ravintio-zero/scripts/console.mjs | new | U3 |
| ravintio-zero/scripts/console-page.html | new | U3 |
| ravintio-zero/standards/roadmap-standards.md | 41ebe298 | U4 |
| src/ravintio-zero/component.yml | 799206f8 | U4 |
| docs/architecture-overview.md | 48e4ec83 | U4 |

## Concurrency plan

U1 builds the readers and the status export. U2 builds the controls. U3 builds the server, entry, and page. U4 writes the docs and living docs. Each unit writes its files in `ravintio-zero/` and `src/ravintio-zero/`.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | scripts/console-read.mjs, scripts/initiative-status.mjs, tests/test-0000641-req-001-002-readers.sh | 1 | none | none |
| U2 | none | scripts/console-control.mjs, tests/test-0000641-req-004-005-controls.sh | 1 | none | none |
| U3 | U1, U2 | scripts/console-server.mjs, scripts/console.mjs, scripts/console-page.html, tests/test-0000641-req-003-006-server.sh | 2 | The server imports the readers and the controls | none |
| U4 | U3 | standards/roadmap-standards.md, component.yml, docs/architecture-overview.md, tests/test-0000641-req-007-docs.sh | 3 | The docs describe the finished server | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | `initiative-status.mjs` can export its reader with no change to its output. | The console copies the logic and a test pins the match. |
| A-002 | A test can bind port 0 and read the address back. | Tests use a fixed free port. |
| A-003 | A fake `gh` on `PATH` stands in for GitHub. | The poll test needs another seam. |

## Open Questions

None.
