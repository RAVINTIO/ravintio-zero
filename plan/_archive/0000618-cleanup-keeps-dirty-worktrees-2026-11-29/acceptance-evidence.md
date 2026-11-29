# Acceptance evidence - 0000618-cleanup-keeps-dirty-worktrees

## Checks

- Baseline clean-clone run on the base commit: 520 feature suites passed, 3 failed, and 19 regression suites passed. The 3 failures are the known baseline failures that step 12 fixes.
- New suites `test-0000618-req-001-keep-uncommitted-worktrees.sh` and `test-0000618-req-002-keep-unpushed-worktrees.sh`: 12 passed each, in the installed tree and the source tree.
- Impact suites pass: `test-0000581-req-001-004-cleanup-script.sh` (28), `test-0000581-req-005-delivery-text.sh`, `test-0000493-req-004-handoff-text.sh`, `test-0000164-req-008`, `test-0000205-req-005`, `test-0000456-req-001`, `test-0000042-req-008`, and `test-0000042-req-005`.
- Per the chart decision, CI runs the full suite on `HEAD`.
- Self-correction cycles: 0.
- OS gap: local macos, CI ubuntu and windows.

## Security

- 0 critical or high findings. Overall risk is low. See `plan/current/security-report.md`.

## Execution evidence

- The script run by hand in a scratch repo kept a worktree with an untracked file and removed a clean one.
- Every acceptance criterion of REQ-001 and REQ-002 verified. Not verifiable: none.

## Search evidence

The agent reported no missing program. No claim rests on documentation alone.

## Docs edit pass

- Changed docs: `docs/architecture-overview.md`, `ravintio-zero/standards/roadmap-standards.md`.
- Cycles: 1 of 3. The fresh-context subagent found no change worth making.
- Final `prose-check.mjs` exit code: 0.
