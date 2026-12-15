---
title: "Verification Report - 0000884-adr-renumber-covers-every-reference"
summary: "Observed behaviour of the renumber command and the merge queue for each acceptance criterion."
---
# Verification Report - 0000884-adr-renumber-covers-every-reference

## What the agent started

- A scratch repository with a merge of two branches that each add ADR 0301. The agent ran `ravintio-zero/scripts/id-collisions.mjs` in it.
- The two new suites, `test-0000884-req-001-004-renumber-reports.sh` and `test-0000884-req-005-queue-stop.sh`. They build their own worlds and run the command and the queue.

## Criteria

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 spaced form | CLI run in the scratch repo | verified | `notes.md` line 1 reads `see ADR 0302 here` after the run |
| REQ-001 AC-2 hyphen form | Suite world `spaced` | verified | The suite found `ADR-0302` in `notes.md` |
| REQ-001 AC-3 base line | Suite world `spaced` | verified | `theirs.md` kept `ADR 0301` |
| REQ-002 AC-1 warning | CLI run in the scratch repo | verified | Printed `warning: notes.md:2: still holds 0301`, exit 0 |
| REQ-002 AC-2 no warning on a rewritten line | Suite world `spaced` | verified | No `warning:` line for lines 1 and 2 |
| REQ-002 AC-3 exit code | CLI run in the scratch repo | verified | Exit 0 with one warning |
| REQ-003 AC-1 hand-renamed ADR | Suite world `handadr` | verified | Printed `skipped: adr 0301`, exit 0 |
| REQ-003 AC-2 hand-renamed backlog entry | Suite world `handbacklog` | verified | Printed `skipped: backlog 0000010`, exit 0 |
| REQ-003 AC-3 file still in the index | Suite world `plain` | verified | Renumbered, no `skipped:` line |
| REQ-004 AC-1 failed rename | Suite world `blocked` | verified | Printed `unresolved: adr 0301:` with the git reason, exit 1 |
| REQ-004 AC-2 last line | Suite world `blocked` | verified | The last line is the `unresolved:` line |
| REQ-004 AC-3 function result | Suite world `fn` | verified | The call returned one `unresolved` item |
| REQ-005 AC-1 queue warning | Suite world `warn`, real queue run | verified | The queue printed the `renumbered:` and `warning:` lines and merged |
| REQ-005 AC-2 queue stop | Suite world `stuck`, real queue run | verified | The queue exited 1 with the old id in its reason and merged nothing |

## Not verifiable

None.
