# Verification Report - 0000889-plan-rules-for-inputs-and-permissions

The agent verified each criterion by running the new suite and reading the installed plan files. The suite is a Bash script, so a run is the observation.

## What the agent started

- `bash ravintio-zero/tests/test-0000889-req-001-003-plan-input-and-permission-rules.sh` against the installed tree.
- `wc -l`, `cat ravintio-zero/skills/*/SKILL.md | wc -l`, `cmp`, and `grep` on the plan skill files.
- The pack runner on 17 affected suites, then the full suite in a clean clone.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1: state reset rule | Run the suite | verified | `plan-state-reset` holds `adds state`, `long-running script`, `names what resets`, and `across that reset`. |
| REQ-001 AC-2: input sample rule | Run the suite | verified | `plan-input-sample` holds `another program writes`, `captured from a real run`, and `One test reads`. |
| REQ-001 AC-3: existing pins hold | Run `test-0000742` and `test-0000877-req-004` | verified | Both suites pass. |
| REQ-002 AC-1: permission exclusions rule | Run the suite | verified | `plan-permission-exclusions` holds `by reference`, `reads that text`, `must exclude`, and `one acceptance criterion for each`. |
| REQ-002 AC-2: contained process rule | Run the suite | verified | `plan-contained-process-cases` holds `contains or sandboxes`, `leave behind`, `hands it`, and `one acceptance criterion for each case`. |
| REQ-002 AC-3: guard rules keep their text | Run `test-0000742` and read `git diff` of `plan-rules.md` | verified | The diff adds lines and the intro sentence only. No guard rule line changes. |
| REQ-003 AC-1: triggered docs rule | Run the suite | verified | `plan-living-docs-triggers` holds `update_when`, `docs/manifest/`, `living docs unit`, and `docs-check.mjs ship`. |
| REQ-003 AC-2: Test impact unit rule | Run the suite | verified | `plan-test-impact-unit` holds `Test impact row`, `needs an edit`, and `a unit or a checklist line`. |
| REQ-003 AC-3: Pack Index row | Run the suite and `wc -l` | verified | The row names six triggers. `SKILL.md` keeps 213 lines. |
| Feature AC 7: skill cap and tree match | `cat ... \| wc -l`, `cmp`, `sync-installed.mjs --check` | verified | The skill files total 1564 of 1720 lines. `cmp` finds no difference. The sync check exits 0. |

## Results

- The new suite reports 16 passed, 0 failed.
- The 17 affected suites report 17 passed, 0 failed.
- The P2 full suite in a clean clone reports 655 passed, 0 failed.
- No criterion is `not-verifiable` or `unverified (docs only)`.
