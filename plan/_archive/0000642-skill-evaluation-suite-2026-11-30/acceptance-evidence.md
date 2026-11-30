# Acceptance evidence - 0000642-skill-evaluation-suite

## Checks

- Full suite in a clean clone at the P2 close: 564 feature suites and 19 regression suites passed, 0 failed.
- An earlier full run failed 2 suites because the README folder table had no row for `evals/`. The briefs moved to `scripts/eval-briefs/` and the rerun passed.
- Baseline on the base commit: 0 failures.
- `consistency-check.mjs`, `sync-installed.mjs --check`, and `prose-check.mjs check` exit 0.
- Self-corrections: 1.

## Security

- 0 critical or high findings. 3 low and 1 informational finding, each mitigated or accepted. See `security-report.md`.

## Execution evidence

- The runner exits 2 with no `--yes` and exits 2 with `CI=true`. Each exit makes no model call.
- With a stub for `claude`, the runner scored the three real briefs at 100 each and exited 0.
- A real `claude -p` run is `not-verifiable` here. It needs paid calls on the maintainer's account.

## Docs edit pass

- Changed docs: the standard, ADR-0374, and the architecture overview. 1 cycle. Final `prose-check.mjs` exit code 0.
