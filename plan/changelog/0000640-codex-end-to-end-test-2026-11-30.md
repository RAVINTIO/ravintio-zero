# Changelog (0000640-codex-end-to-end-test, 30 Nov 2026)

**Feature:** Codex end-to-end setup test
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `ravintio-zero/tests/e2e/codex-setup-e2e.sh` runs setup for Codex in a scratch repo and runs `codex exec`. It prints a `PASS:` or `FAIL:` line for each check.
- The script checks the skills list, the trusted-state merge block, and the untrusted-state merge run. It never touches the person's Codex home and removes its scratch folders on exit.
- `run-tests.sh` lists the script as a known non-suite file. No CI workflow runs it.
- `test-0000640-codex-e2e-script.sh` guards the script with 25 checks. Both trees carry identical copies.
- The tests README describes how to run the script.

## Why

Backlog entry 0000221 asked for an end-to-end test of Codex setup against the real tool. Suites used a fake `codex`, so no test showed that the hooks and skills work in Codex.

## Deviations

- The agent renamed the script from `test-codex-setup.sh` to `codex-setup-e2e.sh`. The runner flags a suite-shaped file in a subfolder as undiscovered.
- The human skipped the real Codex run on 2026-11-30 and accepted the step. Four criteria stay not verified: the skills check, the trusted-state merge block, the untrusted-state merge run, and the stale-record failure. Backlog entry 0000695 tracks the real run.

## Validation results

- The full suite passed in a clean clone: 562 feature suites and 19 regression suites, with no failure.
- The security review rated the change low, with no critical or high finding.
- A run with a fake `codex` verified eight criteria.

## Skipped phases

None.
