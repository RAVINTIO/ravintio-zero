# Acceptance evidence - 0000630-marker-insert-position

- Checks run: the new suite and six impact suites pass. Self-corrections: 0.
- Full suite: not run locally, per the chart decision for a full local run. CI runs it.
- Baseline: three inherited suites fail on the base commit, as in `plan/current/baseline-failures.md`. No new failure.
- Security: no critical or high finding. One informational finding at `src/ravintio-zero/scripts/build-log-mark.mjs:75`.
- Execution: the script placed a marker at line 82 of a template copy, above the divider at line 84. The step's own GREEN and Done calls landed above the divider.
- Docs edit pass: 4 changed docs, 0 cycles, `prose-check.mjs` exit 0.
- Not-verifiable criteria: none.
