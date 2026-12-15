---
title: "Acceptance Evidence - 0000886-guard-advice-and-hook-false-positives"
summary: "Results of the P3 checks for step 10 of initiative 0000876."
---
# Acceptance Evidence - 0000886-guard-advice-and-hook-false-positives

## Checks

| Check | Result |
|-------|--------|
| Full suite in a clean clone of `HEAD` | 663 feature suites and 19 regression suites passed, 0 failed |
| Baseline on the base commit | 660 feature suites and 19 regression suites passed, 0 failed |
| Inherited failures | None |
| Baseline check (`baseline-failures.mjs check`) | No `new:` suite |
| `prose-check.mjs check`, `pack-facts.mjs --check`, `sync-installed.mjs --check` | Clean |
| `docs-check.mjs check` and `docs-check.mjs ship` | Clean |
| `consistency-check.mjs` | Clean |
| Archetype gates | None installed |

Self-correction cycles: 1. The security review found a quote bypass, fixed as REQ-010.

## Security findings

One high finding, fixed. `block-forced-add.mjs` could hide a command substitution behind an ANSI-C quote with an escaped closing quote. Test: `test-0000886-req-005-009-quoted-gh-text.sh`, REQ-010 AC-1. No critical or high finding stays open. Details: `plan/current/security-report.md`.

## Execution evidence

The agent ran the hook with 7 payloads and the helper with 2 targets. Each exit code matched its criterion. Details: `plan/current/verification-report.md`.

## Not verifiable

None.

## Docs edit pass

Four docs changed. The agent reviewed them inline in 0 cycles. The final `prose-check.mjs` exit code is 0.

## OS gap

The clean clone ran on macOS. CI runs ubuntu and windows.
