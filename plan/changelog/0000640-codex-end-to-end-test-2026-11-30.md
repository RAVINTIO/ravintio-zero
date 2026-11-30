# Changelog (0000640-codex-end-to-end-test, 30 Nov 2026)

**Feature:** Codex end-to-end setup test
**Version:** set by the merge queue at merge
**PR:** set at ship

## What changed

- `tests/e2e/codex-setup-e2e.sh` runs a real Codex session against the files that `setup.sh codex` writes. It prints `PASS:` or `FAIL:` for each check and exits 1 on any failure.
- The script checks that `setup.sh codex` exits 0 and names the trust gap. It checks that `merge-guard` exits 2 for a merge command. It also checks that Codex names a RAVINTIO skill and that the merge result matches the trust state.
- The script runs in a fixed temp workspace with a temp `CODEX_HOME`. It copies the sign-in with mode 600 and never bypasses hook trust. It also checks that the person's Codex home stays unchanged.
- `--prepare` builds the workspace with no model call, so a person can make the trust record by hand. `--trust-record` loads it.
- `test-0000640-codex-e2e-script.sh` checks the script's safety rules in CI with no model call.
- `run-tests.sh` lists the script as a known non-suite file in both trees.
- The tests README, the architecture overview, the decisions index, and `component.yml` describe the script. ADR-0372 and ADR-0373 record the decisions.

## Why

No test ran a real Codex session against the setup files. Initiative 0000195 step 14 found two gaps by hand that the file checks missed. Backlog entry 0000221 asked for a repeatable test.

## Deviations

- The script is `codex-setup-e2e.sh`, not `test-codex-setup.sh`. `run-tests.sh` fails on a suite-shaped file that it does not find.
- The agent ran units inline and dispatched no subagent, because each unit is one file or one doc edit.
- The agent made no model call and no `codex` call in P2. The untrusted-state check and the trusted-state check run for the first time in P3, with the human.

## Validation results

- See the P3 report.

## Skipped phases

None.
