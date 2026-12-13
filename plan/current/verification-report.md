---
title: "Verification Report - 0000885-refused-writes-and-strict-mode"
summary: "Per criterion method, outcome, and observation for step 9."
---
# Verification Report - 0000885-refused-writes-and-strict-mode

## What ran

- The agent ran the installed hook `ravintio-zero/hooks/enforcement/check-orchestrator-presence.mjs` with `node`, with strict mode on, in a scratch workspace.
- The suite `test-0000885-req-001-003-refusal-text.sh` ran for the three text requirements.
- The suite `test-0000885-req-004-005-strict-banner.sh` ran for the banner.
- The impact suites ran: `test-0000742`, `test-0000736`, `test-0000245`, `test-0000151-req-007`, `test-0000493`, `test-0000548`, `test-0000205`, `test-0000218`, `test-0000320`, `test-0000399`, `test-0000009`, `test-0000185`, and `test-0000382`.

## Criteria

| Requirement | Criterion | Method | Outcome | Evidence |
|-------------|-----------|--------|---------|----------|
| REQ-001 | AC-1 rule exists | Suite read of `ob-dispatch-open-stops` | verified | Suite passes, 7 of 7 |
| REQ-001 | AC-2 skeleton prompts | Suite count of `prompt:` lines | verified | 2 prompts, 2 name the open stop |
| REQ-001 | AC-3 orchestrator names standard | Suite read of `Subagent Dispatch` | verified | The section names `agent-dispatch-standards.md` |
| REQ-002 | AC-1, AC-2 routes and `/tmp` | Suite read of `ob-hook-refusal-all-routes` | verified | The rule names all terms |
| REQ-002 | AC-3 no guard change | Suite read, and a diff of `gate-write.mjs` against `f550e160` | verified | The rule says "changes no guard". The diff holds no line for the hook |
| REQ-003 | AC-1, AC-2 bypass forms | Suite read of `plan-guard-bypass-separators` | verified | New and old forms present |
| REQ-004 | AC-1 no ack file | Suite run of the hook | verified | Banner holds "Cause: no ack file holds a session id yet" |
| REQ-004 | AC-2 mismatched ack | Real invocation, ack holds a timestamp, session id `S1` | verified | Exit 0. Banner holds the mismatch cause. The timestamp does not appear |
| REQ-004 | AC-3 no session id | Real invocation with no `session_id` | verified | Exit 0. Banner holds "Cause: the hook received no session id" |
| REQ-005 | AC-1 ack effect | Suite run and real invocation | verified | Banner holds "can change a tracked file" |
| REQ-005 | AC-2 coordinator banner | Suite run with an active initiative | verified | Initiative banner holds a `Cause:` sentence |
| REQ-005 | AC-3 one silence only | Suite run with a live then dead marker | verified | A live marker prints nothing. A dead marker and a non-step session print the banner |

## Not verifiable

- A live step session that receives a task notification mid-run. No run reproduces the host notification, so the suite calls the hook directly with the same input.

## Unverified

- None.
