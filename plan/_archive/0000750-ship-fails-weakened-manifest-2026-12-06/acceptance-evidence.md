# Acceptance evidence - 0000750-ship-fails-weakened-manifest

- Checks: prose check, docs check, pack facts, and `sync-installed.mjs --check` exit 0. The full suite result follows in the build log.
- Self-corrections: 3. The P2 fixture fix, the P2 uncommitted schema fix, and the P3 schema link fix.
- Security: no critical or high finding. P3 cycle 1 fixes S-001 (medium). S-002 to S-005 stay open at low severity. S-006 and S-007 are informational and sit in backlog entries 0000807 and 0000808.
- Execution: 9 of 9 criteria verified, with `plan/current/verification-report.md` as the record.
- Not verifiable: none.
- Docs edit pass: 1 cycle, 3 docs reviewed, one edit, `prose-check.mjs` exit 0.
