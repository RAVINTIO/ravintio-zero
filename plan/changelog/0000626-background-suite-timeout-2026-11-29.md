# Changelog (0000626-background-suite-timeout, 29 Nov 2026)

**Feature:** Background suite runs pass a long timeout
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Step 4 of Discovery Start Actions names a background `timeout` of 7200000 for the baseline suite run.
- The `p3-clean-clone` rule of `ravintio-validate-and-accept` names the same `timeout` for the clean-clone run.
- Two suites cover the changes. ADR 0355 records the decision.

## Why

A background command stops after 10 minutes unless the caller passes a longer `timeout`. The pack suite needs about 25 minutes. In a consumer repo, both suite runs of one step stopped at that limit. Backlog entry 0000601 filed the gap.

## Deviations

- The entry names step 15 of Discovery Start Actions. The baseline run is step 4, so the edit went there.
- The agent ran units U-001 to U-003 inline in one tree and dispatched no subagent, because each unit is one small change.

## Validation results

- The two new suites and the nine impact suites pass.
- The agent verified all 4 acceptance criteria by running the suites and reading the edited lines.
- The security review rates the change low risk.
- The P0 baseline run ended with only the 3 known failures. CI runs the full suite on the PR.

## Skipped phases

None.
