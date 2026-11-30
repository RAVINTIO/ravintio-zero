---
title: "Postmortem: 2026-11-30 - Console event stream failure path"
summary: "A blameless record of why a failure path in the console event stream got through P2 and showed up in the P3 security review."
status: "open"
---
# Postmortem: 2026-11-30 - Console event stream failure path

> Path: `plan/postmortems/2026-11-30-console-event-stream-headers.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.

**Trigger:** P2 self-correction
**Feature:** 0000641-local-web-console
**Date:** 2026-11-30

## Summary

In `console-server.mjs`, a failing snapshot after the event stream headers threw inside the catch and could stop the server. The P3 security review found it, and one fix closed it. No release carried the defect.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-30T06:02:12Z | The server suite passed with 39 checks and no check forced a snapshot failure | build log, P2 `GREEN: U3` line |
| 2026-11-30T06:02:18Z | P2 wrote the server with the stream route calling `writeHead` before the snapshot | commit 167a0133, `ravintio-zero/scripts/console-server.mjs` |
| 2026-11-30T06:47:24Z | The P3 code review found the catch path | `plan/current/security-report.md`, S-003 |
| 2026-11-30T06:47:24Z | The fix ended the response when headers were sent | commit c70ae3b4 |

First missed chance to catch it: P2 unit U3, where a test could force a failing reader after the headers.

## 5 whys

1. A failing snapshot could stop the server.
2. The catch called `send`, which wrote headers a second time and threw.
3. No test made the reader fail after the stream began.
4. The plan's acceptance criteria covered tokens, origins, routes, and modes, and none named a failure inside a stream.
5. The plan skill has no prompt to write a criterion for each failure path of a long-lived response.

**Gap:** The plan skill lists no check for failure paths of a streaming response.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | End the response when headers are sent | done | step 28 | `ravintio-zero/scripts/console-server.mjs` | the four 0000641 suites | commit c70ae3b4 |
| preventive | Add a test that a failing snapshot keeps the console running | filed | the next step that touches the console | `ravintio-zero/tests/` | the new test | 0000695 |
| detective | none, because the P3 review already read every catch path and found this one | none | none | none | none | none |
