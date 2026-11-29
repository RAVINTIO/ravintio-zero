# Baseline failures

None.

The P0 baseline run printed no `Feature suites:` line, so `baseline-failures.mjs record` had nothing to read. The chart lists three known baseline failures for steps 1 to 11: `test-0000037-req-004-remove-old-folder.sh`, `test-0000318-req-004-merge-guard-pinned.sh`, and `test-0000450-req-004-report-format.sh`. CI runs the full suite on the PR.
