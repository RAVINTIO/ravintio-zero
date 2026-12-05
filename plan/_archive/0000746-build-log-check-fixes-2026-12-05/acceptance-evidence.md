---
title: "Acceptance Evidence - 0000746-build-log-check-fixes"
summary: "Check results, security findings, and execution evidence for the PR."
status: "active"
version: "0.1.0"
---
# Acceptance Evidence - 0000746-build-log-check-fixes

## Checks

- The baseline passed 598 feature suites and 19 regression suites.
- The full suite at P2 passed 601 feature suites and 19 regression suites.
- Lint, the syntax check, and the archetype gates passed.
- Self-correction cycles: 0.

## Security

- No critical or high finding.
- Three low findings. The first is that check 13 skips a phase whose artefact commits all arrive through a merge.
- See `plan/_archive/0000746-build-log-check-fixes-2026-12-05/security-report.md`.

## Execution evidence

- A merged base commit gave no `Early Complete` finding. A late own commit still gave one.
- The unit mode exited 0 for a good unit, 1 for a bad or absent unit, and 2 with no name.
- A line 5 seconds after its commit passed. Lines 6 and 60 seconds after failed, and the finding named both times.
- The rule is at `ravintio-zero/skills/ravintio-implement/SKILL.md`, anchor `implement-unit-check`.
- No criterion is `not-verifiable`.

## Hook blocks

- `block-forced-add` blocked two calls over script or log text. The agent used the Write and Edit tools, as the message directs.
- `gate-write` blocked a redirect to `.t/s.log`. The agent never wrote that file. It ran the checks and three suites as separate calls with no output file.
- The build log holds each block. Review the second case, because the hook rule bans rewording a command to get past a block.

## Docs edit pass

- Changed docs: `docs/architecture-overview.md`, `docs/how-zero-works.md`, and `docs/adr/0387-build-log-check-unit-mode-and-time-skew.md`.
- One cycle. `prose-check.mjs` exited 0.
