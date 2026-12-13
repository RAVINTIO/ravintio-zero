---
title: "Acceptance Evidence - 0000885-refused-writes-and-strict-mode"
summary: "Results, counts, and cites for the P3 checks of step 9."
---
# Acceptance Evidence - 0000885-refused-writes-and-strict-mode

## Checks

- Impact suites: two runs of 6 and 10 suites passed, 0 failed. They include the two new suites `test-0000885-req-001-003-refusal-text.sh` (7 checks) and `test-0000885-req-004-005-strict-banner.sh` (12 checks).
- `prose-check.mjs check`: exit 0. `pack-facts.mjs --check`: current. `sync-installed.mjs --check`: exit 0. `docs-check.mjs check`: exit 0.
- Full local suite: not run. The baseline run waited for a suite slot behind other steps. The chart row leaves the full run to CI.
- Self-corrections: 0.

## Security

- 3 findings, all informational. 0 critical, 0 high. S-003 stays deferred: a `/tmp` heredoc write still passes `gate-write` (see `plan/current/security-report.md`).

## Execution evidence

- The agent ran `check-orchestrator-presence.mjs` with a mismatched ack: exit 0, banner names the mismatch, and the ack content stays out.
- The agent ran it with no session id: exit 0, banner names the missing id.
- A live suite marker still silences a step session. A dead marker and a non-step session print the banner.
- 12 of 12 criteria verified. 1 not-verifiable item: a live host task notification, covered by a direct hook call.

## Docs edit pass

- 1 of 3 cycles. 2 files changed. Final `prose-check.mjs` exit 0.
