# Acceptance evidence - 0000661-gate-write-bare-root-filename

- Clean-clone suite: 562 feature suites passed, 0 failed. 19 regression suites passed, 0 failed.
- Baseline check: no new failing suite. The baseline file lists none.
- Self-corrections: 0 P3 cycles. One P2 full run showed a transient failure in `test-0000031-req-001-rename.sh`. It passed on a rerun and in the clean clone.
- Execution: 6 of 6 acceptance criteria verified by running `gate-write.mjs`. See `plan/current/verification-report.md`.
- Security: 5 findings, all Low, none open. See `plan/current/security-report.md`.
- Docs edit pass: 1 cycle, no change needed, `prose-check.mjs` exit 0.
- Not verifiable: none.
