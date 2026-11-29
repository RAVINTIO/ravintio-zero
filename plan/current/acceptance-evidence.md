# Acceptance evidence - 0000638-refuse-boot-file-link

## Checks

- New suites: `test-0000638-req-001-boot-file-link-sh.sh` 16 passed, 0 failed. `test-0000638-req-001-boot-file-link-ps1.ps1` 13 passed, 0 failed.
- Impact suites: `test-0000551-req-001-002-setup-sh.sh` 20 passed. `test-0000551-req-001-002-setup-ps1.ps1` 16 passed. `test-0000493-req-004-handoff-text.sh` 6 passed. `test-0000164-req-008` 4 passed. `test-0000042-req-010` 2 passed.
- `sync-installed.mjs --check`, `consistency-check.mjs`, `archetype-gates.mjs`, and `prose-check.mjs` on the changed docs: exit 0.
- Full suite: CI runs it, per the chart decision row for a full local run. The P0 baseline on the base commit shows 535 passed and 3 failed. The base commit already fails `test-0000037-req-004-remove-old-folder.sh`, `test-0000318-req-004-merge-guard-pinned.sh`, and `test-0000450-req-004-report-format.sh`.
- Self-correct cycles: 0.
- `OS gap: local macos, CI ubuntu, windows`. The `.ps1` suites ran locally on `pwsh` 7.6.8.

## Security

No critical or high finding. Two informational findings (S-001 hard link, S-002 check-then-write window), both accepted. See `plan/current/security-report.md`.

## Execution evidence

A direct `setup.sh claude-code` run on a linked `CLAUDE.md` exited 0, printed the refusal line, left the target checksum unchanged, and left the link in place. Every criterion in `plan/current/verification-report.md` is `verified`. None is `not-verifiable`.

## Docs edit pass

Changed docs: `docs/architecture-overview.md` (one sentence), `docs/decisions-index.md` (one row), `docs/adr/0365-setup-refuses-boot-file-link.md`. The agent reviewed them inline, with no subagent, because three small edits did not justify one. `prose-check.mjs check` exited 0.
