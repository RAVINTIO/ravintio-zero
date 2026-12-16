# Execution Plan - Codex setup in a fresh project

**Feature:** 0000904-codex-setup-in-a-fresh-project
**Version:** 0.232.0, set at merge
**Status:** active

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001](requirements/req-001-uncommitted-pack-message.md) | One fix line for an uncommitted pack |
| [req-002](requirements/req-002-setup-text-passes-prose-check.md) | Setup text passes the prose check |
| [req-003](requirements/req-003-doctor-ignores-instruction-block.md) | The doctor ignores the instruction block |
| [req-004](requirements/req-004-codex-real-run-options.md) | One model call for each trust state |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Cost | The real run stays within the approval | 2 model calls unless the human approves more | Count of script runs |
| NFR-002 | Security | The script never prints the sign-in | 0 lines | `test-0000640-codex-e2e-script.sh` |

## P3 run method

REQ-004 AC-3 is a real run of `codex-setup-e2e.sh`. P3 first prints a `Question:` line and waits for the human. No model call runs before the answer.

| Answer | Edits that follow |
|--------|-------------------|
| Trusted and untrusted runs pass | `docs/architecture-overview.md` records the result. The stale case goes to the backlog. |
| The human approves a third call and it passes | The same doc records all three states |
| A run fails | The P3 report records it. A backlog entry holds the open check. |
| The human declines | The doc keeps its "no real run" line. A backlog entry holds the check. |

## Test impact

Free lines under the cap: 142 of 1720. No unit edits a skill.

| Cause | Test | Unit |
|-------|------|------|
| Output order, uncommitted list | `test-0000382-req-002-clean-tree-check.sh`, `test-0000382-req-001-update-and-doctor.sh` use a committed pack, so no edit | U1 |
| Doctor comparison | `test-0000382-req-001-update-and-doctor.sh` | U2 |
| Call count and two test trees | `test-0000640-codex-e2e-script.sh` | U3 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U1 |
| New test file | `test-0000164-req-008` and `test-0000314-req-003-suite-keeps-step-logs.sh` | U1, U2, U3 |
| Living doc edit | grep `tests/` for `architecture-overview.md` before the edit | U4 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/setup.sh` and its mirror | 85db5455 | U1 |
| `src/ravintio-zero/setup.ps1` and its mirror | 85db5455 | U1 |
| `src/ravintio-zero/getting-started.md` | c269f565 | U1 |
| `ravintio-zero/getting-started.md` | 6bc409da | U1 |
| `src/ravintio-zero/scripts/install-lifecycle.mjs` and its mirror | b7036830 | U2 |
| `src/ravintio-zero/tests/e2e/codex-setup-e2e.sh` and its mirror | 06b86aaf | U3 |
| `src/ravintio-zero/tests/test-0000640-codex-e2e-script.sh` and its mirror | 06b86aaf | U3 |
| `docs/architecture-overview.md` | ff015a3d | U4 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | `src/ravintio-zero/setup.sh`, `src/ravintio-zero/setup.ps1`, `src/ravintio-zero/getting-started.md`, `src/ravintio-zero/tests/test-0000904-req-001-002-setup.sh`, `ravintio-zero/setup.sh`, `ravintio-zero/setup.ps1`, `ravintio-zero/getting-started.md`, `ravintio-zero/tests/test-0000904-req-001-002-setup.sh` | 1 | none | none |
| U2 | none | `src/ravintio-zero/scripts/install-lifecycle.mjs`, `src/ravintio-zero/tests/test-0000904-req-003-doctor.sh`, `ravintio-zero/scripts/install-lifecycle.mjs`, `ravintio-zero/tests/test-0000904-req-003-doctor.sh` | 1 | none | none |
| U3 | none | `src/ravintio-zero/tests/e2e/codex-setup-e2e.sh`, `src/ravintio-zero/tests/test-0000640-codex-e2e-script.sh`, `ravintio-zero/tests/e2e/codex-setup-e2e.sh`, `ravintio-zero/tests/test-0000640-codex-e2e-script.sh` | 1 | none | none |
| U4 | U1, U2, U3 | `docs/architecture-overview.md` | 2 | It describes the finished units | none |

U1 covers REQ-001 and REQ-002 because both edit `setup.sh`.

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A change in `.codex/hooks.json` makes the trust record stale | The stale case fails |

## Open Questions

| ID | Question | Blocking |
|----|----------|----------|
| Q-001 | Which real runs does the human approve? | REQ-004 AC-3, at P3 |
