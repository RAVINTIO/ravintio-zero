# Acceptance evidence - 0000625-clean-clone-suite-gaps

- Checks: the three fixed suites and the three new suites pass in a clean clone of `HEAD` (`plan/current/verification-report.md`). Five impact suites pass. `prose-check.mjs check` passes on the changed docs.
- Self-corrections: 0.
- Baseline: the P0 run on the base commit fails exactly the three suites this step fixes, and nothing else (`plan/current/baseline-failures.md`). 521 feature suites and 19 regression suites passed.
- Full suite: left to CI, per the chart decision for a run past the tool time limit. The clean clone run covers the six suites the step touches.
- Security: 0 critical, 0 high. Two informational findings (`plan/current/security-report.md:15`).
- Execution: 6 criteria verified by clean-clone runs (`plan/current/verification-report.md:13`). 0 not-verifiable.
- Docs edit pass: 1 cycle, no change, `prose-check.mjs` exit 0.
