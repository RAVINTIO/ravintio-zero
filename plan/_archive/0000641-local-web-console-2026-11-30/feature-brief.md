---
title: "Feature Brief - Optional local web console"
summary: "An opt-in localhost web page that shows initiative and pipeline progress and sends the driver the controls it already accepts."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Optional local web console

**Feature ID:** 0000641-local-web-console

Pulled in from backlog entry 0000605 by the step 28 row of initiative 0000613.

## Business Goal

The human follows an initiative through the coordinator's chat replies. To see a step's phase, a queue stop, or a ready PR, the human asks the coordinator, and each control needs a coordinator turn. An optional localhost console shows that progress between replies and sends the controls the driver already accepts.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Monitor | As a human on the loop, I open one page, so that I see the driver, each step, its log, the merge queue, and disk health without asking the coordinator. | must-have | 1 |
| Control | As a human on the loop, I click a control, so that the same script the coordinator runs pauses the run, starts or stops the driver, queues an item, or drains one. | must-have | 1 |
| Safe by default | As a human on the loop, I start the console with a command and a token, so that no other page or machine reaches it. | must-have | 1 |

## Waves

| Wave | Features Included | Ships When |
|------|-------------------|------------|
| 1 | All three | The tests pass in both test trees |

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Holds the console scripts, page, tests, and docs |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| none. The console reads files the driver and steps own and adds no state | ravintio-zero | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| console | `initiative-status.mjs`, `initiative-pause.mjs`, `initiative-queue.mjs`, `initiative-run.mjs` | module import and child process | Existing arguments only |
| console | GitHub | `gh pr checks`, at most once a minute | Existing `gh` calls only |
| browser | console | HTTP and server-sent events on `127.0.0.1` | Token on every request |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node.js (ES modules), one static HTML page with no build step |
| Runtime | Node, `node:http`, no new runtime dependency |
| Testing | Bash tests under `ravintio-zero/tests/` that call Node helpers |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- `console.mjs` and its modules: readers, controls, server, and one static page.
- Monitoring of the driver, steps, running step detail, live log, events, merge queue, and health.
- Controls: pause request and cancel, driver start and stop, queue an item, drain a step.
- Token, loopback bind, `Origin` check, redaction, and a read-only mode.
- A single gated run view from `plan/current/` outside an initiative.
- Tests, docs, and an ADR.

### Out of Scope
- A merge into `main` or a direct merge of a step PR.
- A working-tree edit while the driver holds the lock.
- A resume or a prompt into a running step.
- Setup installing or starting the console.
- HTTPS, accounts, or a remote bind.

### Deferred
- A skill that reuses the readers. The modules allow it and nothing blocks on it.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Network exposure | Listens on the loopback address only | Test reads the bound address |
| GitHub polling | At most one `gh` poll a minute | Test with a fake `gh` and a counter |
| Dependencies | 0 new runtime packages | Diff of package files |

## Constraints and Assumptions

### Constraints
- Every control calls the script the coordinator runs, so every guard still applies.
- The page never shows a credential.

### Assumptions
- A browser on the same machine opens `http://127.0.0.1:{port}/?token={token}`.
- `initiative-status.mjs` holds the canonical status logic, so the console reuses it.

## Scenario Paths

**Happy path:** The human runs `node ravintio-zero/scripts/console.mjs`, opens the printed URL, sees the status, and clicks a control. The control runs the existing script and the page updates.

> Start, open, watch, control.

**First-run path:** No initiative exists. The console serves a gated run view from `plan/current/`, or says no run is active.

> A missing initiative never crashes the server.

**Error / sad path:** A request has no token or a foreign `Origin`. The server answers 403 and changes nothing. A control script fails and the page shows its stderr line.

> Fail closed.

**Cross-session continuity:** The console holds no state. A restart reads the same files and shows the same view. A control that wrote a file before the console stopped keeps its effect.

> Stateless.

## Acceptance Criteria

- [ ] The console status JSON matches `initiative-status.mjs` on a fixture repo.
- [ ] A request without the token, or with a foreign `Origin`, gets 403.
- [ ] The server listens only on `127.0.0.1`.
- [ ] The pause control writes the same file as `initiative-pause.mjs request`.
- [ ] No control exists for a merge, a resume, or a working-tree edit.
- [ ] The log tail strips tokens and keys.
- [ ] Read-only mode turns off every control.
