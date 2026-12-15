---
title: "Acceptance Evidence - 0000895-p0-start-order-and-baseline-timing"
summary: "Results, counts, and cites for the P3 checks."
---
# Acceptance Evidence - 0000895-p0-start-order-and-baseline-timing

## Checks

- Targeted suites: 22 passed, 0 failed. They cover the three new suites and the suites that pin the edited rules, scripts, and doc.
- `prose-check.mjs`, `pack-facts.mjs`, and `sync-installed.mjs` report clean.
- `docs-check.mjs check` reports ok for 417 files. `docs-check.mjs ship` reports ok.
- `archetype-gates.mjs` finds no gates installed.
- The chart decision row for a full local run leaves the full suite to CI.
- Self-corrections: 1. The first `how-zero-works.md` edit passed the word limit, and the agent shortened the step.

## Security

No critical or high finding. See `plan/current/security-report.md`.

## Execution evidence

- Check 15 fails with `plan/.run-mode` moved aside and passes with it back. See `plan/current/verification-report.md`.
- `baseline-failures.mjs record -` records a suite from timestamped input.
- Not verifiable: a real GitHub Actions log. The check reads a hand-built sample.

## Docs edit pass

One user-facing doc changed, `docs/how-zero-works.md`. `prose-check.mjs check --files docs/how-zero-works.md` exits 0 after 1 cycle.
