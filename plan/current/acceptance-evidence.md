---
title: "Acceptance evidence - 0000751-ci-runs-langfuse-client-tests"
summary: "Results of the checks, the security review, and the execution evidence for the Langfuse client CI job."
---
# Acceptance evidence - 0000751-ci-runs-langfuse-client-tests

## Checks

- Full suite in a clean clone of the final tree: 605 feature suites and 19 regression suites passed, 0 failed.
- Baseline: 0 inherited failures and 0 new failures.
- Lint: the prose check, the pack facts check, the installed copy check, the docs check, and the consistency check all exit 0.
- Self-corrections: 1. The first full run failed `test-0000642-req-001-002-runner.sh`. The step moved the runner path into `EVAL_SCRIPTS`. The postmortem is `plan/postmortems/2026-12-06-workflow-edit-missed-a-text-ban.md`.

## Security

- Critical findings: 0. High findings: 0. Overall rating: Low. See `plan/current/security-report.md`.
- The job has read-only contents, no secret, a pinned checkout, and `--ignore-scripts` on the install.

## Execution evidence

- REQ-001 AC-1 and AC-2: verified from the parsed job at `.github/workflows/ravintio.yml:237`.
- REQ-002 AC-1 and AC-2: verified by running the client suite on a pack copy with no packages, with and without `RAVINTIO_REQUIRE_LANGFUSE=1`.
- REQ-001 AC-3: not-verifiable here. It has the `CI` mark, so the first CI run of this pull request decides it.

## Docs edit pass

- Changed docs: `docs/architecture-overview.md`, `src/ravintio-zero/tests/README.md`, and the changelog.
- Cycles: 1. The reviewer made no change. `prose-check.mjs check --files` on the changed docs exits 0.

## For the reviewer

- A repository admin must add `eval-langfuse-client` to the required checks. Backlog entry 0000812 files it.
- The workflow runs `ubuntu-latest`, and the job assumes Node.js 22 or later. The first CI run shows whether that holds.
- `test-0000642-req-001-002-runner.sh` bans the text `eval-run` in any workflow. The job meets that rule with a suite variable. The ban suite keeps its text.
