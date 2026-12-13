# Acceptance evidence - 0000881-queue-check-reads-and-recovery

- Suites that name the changed files: 169 of 170 passed. The failure is `test-0000031-req-001-rename.sh`, which counts live files that name the old folder. Step scratch under `.t/` held clean clones that name it. The step changed none of those files.
- The full suite: not run locally. A baseline run waited for a suite slot behind other sessions. The chart decision for a long local run applies, and CI runs the full suite.
- Self-correction cycles: 1. The queue stub in `test-0000464-req-001-002-queue-branches.sh` lacked `billing-failure.mjs`. The pin moved and the suite passes.
- Execution verification: 4 of 4 requirements verified by running the new suites against real git repos with a fake `gh`. See `plan/current/verification-report.md`.
- Security review: overall risk low. 0 critical, 0 high. See `plan/current/security-report.md`.
- Docs edit pass: 1 cycle. `prose-check.mjs check --files` exits 0 on the four changed docs.
- Not verifiable: the recovery against a real GitHub hold and a real billing failure.
