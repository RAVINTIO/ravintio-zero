# Changelog (0000621-working-step-sandbox, 29 Nov 2026)

**Feature:** Opt-in step sandbox tested live
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `RAVINTIO_STEP_SANDBOX=1` makes the driver pass `--settings` to each step session and each resume. Any other value passes none.
- The settings allow `github.com`, the SSH agent socket, and writes to the worktree, its git folder, the control folder, and `.t`.
- A sandboxed start prompt and continue prompt tell the session to stop with a `Blocked:` line that names the path when a write fails.
- `step-sandbox-settings.mjs` builds the settings. `step-sandbox-probe.mjs` runs a real `claude -p` session and reports push, `mktemp`, and blocked-write results.
- `run-tests.sh` and the 0000621 suites clear `RAVINTIO_INITIATIVE_ROOT`, `RAVINTIO_INITIATIVE_CONTROL`, and `RAVINTIO_INITIATIVE_QUEUE`. A suite run by hand no longer writes into the live control folder. This came from queue item `step-8-control-leak`.
- Five suites cover the changes. The ADR-0352 revision, the roadmap standards, and the architecture overview describe them.

## Why

PR #256 removed the sandbox because it blocked `git push` over SSH and `mktemp`. Step sessions then wrote anywhere the user could. The sandbox returns as an opt-in with settings that allow what a step needs. A live probe proves the settings work.

## Deviations

- The agent ran units U1 to U4 inline, because each depends on the one before it.
- U2 has no RED run. The agent wrote the probe script and its suite together.
- The local full suite did not run on HEAD. The chart's Decisions row for a full run past the tool time limit applies, so CI runs it.
- The live probe passed on the first run, so the Decisions rows for a failed probe did not apply.

- The coordinator queued item `step-8-control-leak` at P4. It added REQ-005 and a postmortem at `plan/postmortems/2026-11-29-suite-wrote-live-ready-file.md`.

## Validation results

- The five new suites and the touched-file suites pass.
- `test-0000493-req-001-003-handoff.sh` fails 3 checks in the step worktree. It passes in the clean-clone baseline run.
- The live probe on Claude Code 2.1.332 passed all four checks. A control run outside the sandbox showed the probe tells the two cases apart.
- The baseline run ended with the 3 known failures. The security review found 4 low findings and no critical or high one.

## Skipped phases

None.
