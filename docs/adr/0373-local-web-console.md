---
title: "ADR 0373: Optional local web console"
summary: "The console is an opt-in loopback server that reads driver files and runs existing scripts, with a token, an Origin check, and no merge or resume control."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000641-local-web-console"
---
# ADR-0373 - Optional local web console

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000641-local-web-console
**Component:** ravintio-zero
**File:** `docs/adr/0373-local-web-console.md`
**Date:** 2026-11-30

## Context

The human follows an initiative through coordinator replies. Each control needs a coordinator turn. The driver and the steps already write the state the human wants to see, and the coordinator already runs a script for each control.

## Decision

Add an opt-in console. The human starts it with `node ravintio-zero/scripts/console.mjs`. Setup never installs or starts it.

- The server binds to `127.0.0.1`. Each start prints a URL with a random token. Every request needs the token and every POST checks `Origin`.
- Readers import the reader that `initiative-status.mjs` exports, so the status never forks. The console adds no state of its own.
- Each control runs an existing script: `initiative-pause.mjs`, `initiative-run.mjs`, or `initiative-queue.mjs`. Queue items and pause cancel write the same files the scripts write.
- The driver stop control sends SIGTERM to the pid in the lock, with `confirm: true`. The driver ends its own sessions on that signal. The console never signals a step pid.
- The server has no route to merge, resume, prompt a step, or edit the tree.
- One timer polls `gh` at most once a minute. A `--read-only` option turns off every control.
- Files stay flat in `ravintio-zero/scripts/` with a `console-` prefix, so setup and the mirror check need no change.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Third-party web framework | Less code for routing | A new runtime dependency | The pack scripts use Node only |
| Reimplement the status reader | No change to `initiative-status.mjs` | Two readers can drift | A shared export keeps one source |
| A terminal UI | No browser, no network | No live log view, no clickable controls | The entry asks for a web page |
| Stop the driver through the pause file only | Never ends a session | Slow, and no stop when the driver hangs | Pause stays a separate control |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | Gains five console files, two test groups, and a roadmap standards section. `initiative-status.mjs` exports its reader. |

## Consequences

**Positive:**
- The human sees the run state between replies.
- Every control keeps the guards of the script it calls.

**Negative:**
- A local server is a new attack surface.
- A driver stop ends the running sessions.

**Risks:**
- A cross-site POST. The token and the `Origin` check cover it.
- A secret in a log line. The reader redacts known token and key patterns.

## Related ADRs

- ADR-0314 - related-to (the status view and events)

## Supersedes

- None.
