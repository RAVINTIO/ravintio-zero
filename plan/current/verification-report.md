---
title: "Verification report: 0000643 Langfuse skill evaluation"
summary: "Execution verification of the acceptance criteria after the Langfuse v4 rework."
status: "active"
version: "0.2.0"
---
# Verification report: 0000643 Langfuse skill evaluation

The agent ran the real scripts against throwaway fixtures. The fixtures held a stub `claude` script, a stub Langfuse server on the loopback address, fake client modules, and small git repos. The packages came from `npm ci` in `ravintio-zero/scripts/eval-langfuse`. The live run on 2026-12-04 used the human's Langfuse server and real `claude -p` sessions.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 to AC-3 | REQ-001 suite with a fake client. A capture server then read the real OTLP body. | verified | Two rows gave two traces. Each held the three tags, one shared experiment ID, and the dataset item ID. |
| REQ-002 AC-1 to AC-3 | REQ-002 suite, which runs `eval-run.mjs` with a stub `claude`. | verified | Options reached the clone and `results.json`. A missing key exited 2 with no stub call. |
| REQ-003 AC-1 to AC-3 | REQ-003 suite, which runs `eval-compare.mjs`. | verified | 48 checks passed. |
| REQ-004 AC-1 to AC-3 | REQ-004 suite, which runs the runner and scans the tracked files. | verified | No key and no Basic value reached an output. A failed upload exited 1. |
| REQ-005 AC-1 to AC-3 | REQ-005 suite, which pipes commands into the real hook. | verified | `(cd src/comp); echo x > a.txt` exits 2. `cd src/comp && echo x > a.txt` exits 0. Each F-06 to F-08 form exits 2. |
| REQ-006 AC-1 to AC-3 | REQ-006 suite. `docker compose config` read the guide override against the Compose file on Langfuse `main`. | verified | Every host port bound to `127.0.0.1` in the planned range. |
| REQ-007 AC-1 to AC-3 | REQ-007 suite with the real packages against the stub server. | verified | A 207 rejection, a 400 on the trace route, and a partial success each exited 1 with the server message. An accepted run exited 0. |
| REQ-008 AC-1 to AC-3 | REQ-008 suite under `bash` and `zsh`. | verified | Each block parsed. Both shells loaded the keys from a sample `.env` and printed nothing. |
| Start of a stack from the guide | `docker compose up` of a second, throwaway stack. | not-verifiable | Docker Desktop has 2 GB of memory. The second stack did not start. The human's own stack runs from an earlier install. |
| Live upload to a Langfuse v4.93.0 server | The agent ran `eval-run.mjs --yes --langfuse` for the human. | verified | Exit code 0, so Langfuse accepted every event. The run cost 3.14 USD. |
| Traces visible in the Langfuse web page | Not observed. The v4 read API returns 404 in `events_only` mode. | not-verifiable | The human checks **Tracing** and **Experiments**. |
| Live brief run builds the brief | Read `claude-output.txt` and `git status` in each clone. | failed | All three sessions stopped at P0 on denied permissions. No clone held a change. See below. |

## The live run scores

Each brief scored 80 with 1 breach. The breach is `Rework loops per requirement (highest)`, 3 on REQ-001, against a threshold of 2.

That count is not from a brief run. No session wrote a file, so `findRunFolder` scored the `plan/current` that each clone already held. That folder is step 30's own run. Its third REQ-001 rework line arrived with the v4 rework, which moved the score from 100 to 80.

The v3 run at 03:23 has the same fault. Its three sessions also stopped at P0. So neither set of scores, criteria counts, or costs per brief measures a skill. The breach is not model variance, and step 30's runner change did not cause it. The fallback arrived with 0000642. Backlog entry 0000704 holds the fault, and this step doesn't fix it. The install guide now warns the reader.
