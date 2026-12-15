# Verification Report - 0000888-plan-scan-causes-for-doc-readers-and-pins

The agent verified each criterion by running the new suite and reading the installed pack files. The suite is a Bash script, so a run is the observation.

## What the agent started

- `bash ravintio-zero/tests/run-tests.sh test-0000888-req-001-003-plan-scan-doc-reader-causes.sh` against the installed tree.
- `wc -l`, `cmp`, and `grep` on the plan and P3 skill files.
- The pack runner on 16 affected suites, then the full suite in a clean clone.
- `docs-check.mjs check`, `process-trace.mjs check`, and `prose-check.mjs check` on the edited docs.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1: doc readers | Run the suite | verified | `piv-cause-fixture-pinned` holds `Living doc edit`, `limits`, `how-zero-works-trace.tsv`, and `each edited rule anchor`. |
| REQ-001 AC-2: line window | Run the suite | verified | The same rule holds `Line window`, `sed -n`, `head -`, and `pushes a pinned line out of the window`. |
| REQ-001 AC-3: existing pins hold | Run `test-0000383`, `test-0000562`, `test-0000567`, and `test-0000887` | verified | All four suites pass. The scan holds 25 lines. |
| REQ-002 AC-1: human stop rule | Run the suite | verified | `plan-human-stop-edits` holds `planned human stop`, `each possible answer`, and `unit`. The Pack Index row names a planned human stop. |
| REQ-002 AC-2: detached run | Run the suite | verified | `piv-p3-test-step` holds `baseline-command.mjs`, `repo's own test`, `time limit`, `detached`, and `7200000`. |
| REQ-002 AC-3: size holds | `wc -l` and `test-0000877-req-004` | verified | The plan `SKILL.md` holds 213 lines. The suite passes. |
| REQ-003 AC-1: discovery rule | Run the suite | verified | `piv-cause-new-test-file` holds `Discovery rule`, `is_known_file`, `run-tests.sh`, and `suite-shaped file in a subfolder`. |
| REQ-003 AC-2: existing terms stay | Run `test-0000383`, `test-0000562`, `test-0000577`, `test-0000627`, and `test-0000887` | verified | All five suites pass. |
| REQ-003 AC-3: trees match | `cmp` and `sync-installed.mjs --check` | verified | `cmp` finds no difference. The sync check exits 0. |

## Results

- The new suite reports 1 passed, 0 failed.
- The affected suites report 16 passed, 0 failed.
- The P2 full suite in a clean clone reports 664 passed, 0 failed. The baseline reports 663 passed.
- No criterion is `not-verifiable` or `unverified (docs only)`.
