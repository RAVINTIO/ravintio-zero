#!/usr/bin/env bash
# A stand-in for pipeline-wait.mjs in suites that run the merge queue or the driver (0000880).
# It prints a passing line and exits 0, so a suite with a fake gh never waits for a real run.
# A suite that tests the wait itself sets MQ_PIPELINE_WAIT_BIN or RAVINTIO_PIPELINE_WAIT_BIN to its own stub.
echo "pipeline-wait: passed: stub"
exit 0
