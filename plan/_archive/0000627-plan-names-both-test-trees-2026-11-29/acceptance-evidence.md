# Acceptance evidence - 0000627-plan-names-both-test-trees

## Checks

- Clean-clone run of `HEAD`: 518 feature suites passed, 3 failed. The baseline file names all 3. `baseline-failures.mjs check` exits 0 and prints no `new:` line.
- Regression suites: 19 passed, 0 failed.
- New suite `test-0000627-req-001-new-test-source-copy.sh`: 5 passed in each test tree.
- Eleven impact suites pass: 0000383, 0000562, 0000577, 0000620, 0000567 to 0000571, 0000493-req-004, and 0000164-req-008.
- Self-correction cycles: 0.
- OS gap: local macos, CI ubuntu and windows.

## Security

- 0 critical or high findings. Overall risk is low. See `plan/current/security-report.md`.

## Execution evidence

- AC-1 verified: `test-impact-causes.md:11` names `src/ravintio-zero/tests/`, `sync-installed.mjs`, and `second write target`.
- AC-2 verified: the scan holds 22 lines and both trees match.
- Not verifiable: none.

## Search evidence

The agent reported no missing program. No claim rests on documentation alone.

## Docs edit pass

- Changed docs: `docs/architecture-overview.md`.
- Cycles: 1 of 3. The subagent split one 26-word sentence.
- Final `prose-check.mjs` exit code: 0.
