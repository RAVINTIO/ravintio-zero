---
title: "Acceptance Evidence - 0000635-commit-p3-reports"
summary: "Checks, security findings, and execution evidence for the PR."
---
# Acceptance Evidence - 0000635-commit-p3-reports

## Checks

- Clean-clone full suite: 551 feature suites and 19 regression suites passed, 0 failed.
- Baseline check: exit 0. The base commit had no failing suite, and the run found no new one.
- Archetype gates: exit 0, no gates installed.
- Sync check `sync-installed.mjs --check`: exit 0. `diff -rq src/ravintio-zero ravintio-zero` prints nothing.
- Self-corrections: 0 cycles.
- Earlier local full run: 550 passed, 1 failed. `test-0000031-req-001-rename.sh` failed while a baseline clone sat under `.t/`. It passed alone and in the clean clone.

## Security findings

- No critical or high finding. Four findings, three informational and one low, all mitigated or accepted.
- `ravintio-zero/scripts/resume-detect.mjs:251` runs `git` with fixed arguments and no shell.

## Execution evidence

- The agent ran `resume-detect.mjs` against a scratch repo. An untracked `security-report.md` with no P3 heading printed `untracked P3 report: no P3 block`.
- The finding stayed silent after the commit and with a `### P3:` heading.
- Every acceptance criterion in REQ-001 to REQ-003 is `verified`. None is `not-verifiable`.

## Docs edit pass

- Changed docs: `docs/architecture-overview.md` and the changelog record.
- Cycles: 1. The reviewer changed nothing. `prose-check.mjs` exit code: 0.

## Search evidence

Every program ran. Every claim has a run behind it.
