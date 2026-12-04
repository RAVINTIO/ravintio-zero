# Acceptance evidence - 0000639-grep-q-pipefail-check

## Checks

- New suite: `test-0000639-req-001-grep-q-pipefail-style.sh` 5 passed, 0 failed, in both trees. It runs in 1.6 seconds.
- Edited suites: 64 suites in each tree gave the same `Results:` and `FAIL` lines on the base commit and on the change.
- Impact suites: `test-0000493-req-004-handoff-text.sh` 6 passed. `test-0000164-req-008-no-process-substitution-loops.sh` 4 passed. `test-0000042-req-010-pack-wording-allowlist.sh` 2 passed. `test-0000204-req-003-living-docs.sh` 6 passed.
- `sync-installed.mjs --check`, `consistency-check.mjs`, `archetype-gates.mjs`, `backlog-index.mjs --check`, and `prose-check.mjs` on the changed docs: exit 0.
- Full suite in a clean clone of `HEAD`: 561 feature suites and 19 regression suites passed, 0 failed. The base commit passed 560 and 19. `baseline-failures.md` lists none.
- Self-correct cycles: 0.
- `OS gap: local macos, CI ubuntu, windows`. The change edits Bash suites only.

## Security

No critical or high finding. Two informational findings (S-001, S-002), both accepted. See `plan/current/security-report.md`.

## Execution evidence

A scratch copy of `tests/` with one planted `printf x | grep -q x` suite made the style test fail and name the file and line. The same copy with `grep x >/dev/null` passed. Every criterion in `plan/current/verification-report.md` is `verified`. None is `not-verifiable`.

## Docs edit pass

Changed docs: `docs/decisions-index.md` (one row), `docs/adr/0371-grep-q-pipefail-style-test.md`, and the changelog record. One subagent reviewed them in 1 cycle. It corrected the ADR line count, and `prose-check.mjs check` exited 0.
