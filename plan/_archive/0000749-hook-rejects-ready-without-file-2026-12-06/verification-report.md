---
title: "Verification Report - 0000749-hook-rejects-ready-without-file"
summary: "All 18 criteria behaved as written when the hook ran through the guard launcher."
status: "active"
version: "0.1.0"
---
# Verification Report - 0000749-hook-rejects-ready-without-file

## How the agent ran the software

The agent piped `Stop` payloads into `guard-run.mjs advisory check-reply-writing.mjs`, which is the command that setup wires. Each run used the real `initiative-ready.mjs` or a stub, and a scratch control folder under the step temp folder. Each run exited 0.

## Criteria

| Criterion | Trigger | Observed | Test | Outcome |
|-----------|---------|----------|------|---------|
| REQ-001 AC-1 | no ready file | block, trigger A | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-001 AC-2 | ready file holds 5 | pass, trigger B | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-001 AC-3 | malformed, empty, and symlinked file | block, three triggers | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-002 AC-1 | no ready script | block | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-002 AC-2 | script exits 0 with no output | block | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-002 AC-3 | script ends on `SIGTERM` | block | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-003 AC-1 | claim in parentheses | block | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-003 AC-2 | claim behind a case pattern | block | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-003 AC-3 | claim behind a quote mark | block | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-004 AC-1 | claim in braces | block | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-004 AC-2 | claim behind marks, time, and phase prefix | block | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-004 AC-3 | claim in a sentence | block | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-005 AC-1 | no writing output style | block | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-005 AC-2 | claim after 21000 characters | block | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-005 AC-3 | `stop_hook_active` true | block, trigger F | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-006 AC-1 | not a step session | pass, trigger D | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-006 AC-2 | `Blocked:` reply that mentions the status | pass, trigger E | `test-0000749-req-001-ready-claim-check.sh` | verified |
| REQ-006 AC-3 | claim only in the transcript | block | `test-0000749-req-001-ready-claim-check.sh` | verified |

## Not observed

- A-001, that Claude Code honours a `block` decision from a `Stop` hook: unverified (docs only). No live Claude Code session ran the new hook.
