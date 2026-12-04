---
title: "Postmortem: 2026-12-04 - Old client and silent upload failure"
summary: "A blameless record of why a client that the current Langfuse server rejects reached the live run, and why the runner still exited 0."
status: "open"
---
# Postmortem: 2026-12-04 - Old client and silent upload failure

> Path: `plan/postmortems/2026-12-04-old-client-and-silent-upload-failure.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** escaped defect
**Feature:** 0000643-langfuse-skill-evaluation
**Date:** 2026-12-04

## Summary

In the live run at the P3 stop, a Langfuse 4.93.0 server rejected every trace event, and the runner exited 0. Two commands in the install guide also failed on macOS. The step needed a rerun from P1.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-30T08:15:04Z | P1 closed with the `langfuse` package pinned at 3.39.2 and a design that kept exit 0 after a failed upload | `plan/current/build-log.md`, line `Complete: P1` |
| 2026-11-30T09:10:02Z | P2 closed with the full suite green against a fake client | `plan/current/build-log.md`, line `Complete: P2` |
| 2026-11-30T10:00:55Z | P3 stopped for the live run | `plan/current/build-log.md`, line `Human stop` |
| 2026-12-04T03:43:54Z | The live run showed the rejected trace events | `plan/current/build-log.md`, line `Resolved: P3 human stop` |

First missed chance to catch it: the P1 plan. It pinned a client without a check of the server release that the guide installs.

## 5 whys

1. The server rejected every trace, and the runner reported success.
2. The runner used the version 3 client against a version 4 server, and its design kept exit 0 after a failed upload.
3. Every test used a fake client, so no test saw a server response or a rejection.
4. The requirements named the client calls. They named no response from the server and no outcome for a rejected event.
5. The plan skill asks for no check of a pinned dependency against the latest release or the target server.

**Gap:** No plan check compares a pin with the server that the feature targets. CI also runs no test against the real client.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Move to the version 6 client, exit 1 on a rejected upload, and fix the guide commands | done | step 30 | `ravintio-zero/scripts/eval-langfuse/` and `docs/langfuse-local-install.md` | `test-0000643-req-007-rejected-upload.sh` and `test-0000643-req-008-runbook-shells.sh` | 37d509a8 and fa707c4f |
| preventive | Ask the plan skill to check each new pin against the latest release and the target server | filed | pack maintainer | `ravintio-zero/skills/ravintio-plan/SKILL.md` | A suite that checks the plan skill holds the rule | 0000721 |
| detective | Run the real client tests in CI | filed | pack maintainer | `.github/workflows/ravintio.yml` | The new CI job | 0000720 |
