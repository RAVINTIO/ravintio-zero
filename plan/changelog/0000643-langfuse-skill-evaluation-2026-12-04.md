# Changelog (0000643-langfuse-skill-evaluation, 04 Dec 2026)

**Feature:** Langfuse skill evaluation
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `eval-run.mjs` gains `--skill`, `--model`, `--ref`, and `--langfuse`. It writes `results.json` with the score, the cost, the turns, and the tokens for each brief.
- `scripts/eval-langfuse/` sends one trace for each brief to a local Langfuse v4 over OpenTelemetry. It uses the version 6 JavaScript SDK in its own folder, with exact versions.
- A rejected or failed upload exits 1 and prints the server message.
- `eval-compare.mjs` prints two result sets side by side.
- `gate-write` checks a write after a subshell `cd` against the folder before the subshell too.
- `docs/langfuse-local-install.md` gives the local install steps, and the architecture overview links to it.
- ADR-0377 records the reporter decision.

## Why

The runner kept no history, so the maintainer could not compare two skill commits or two models. Backlog entry 0000254 asked for that record. Queue items added the guard fix, the install guide, the move to Langfuse v4, and two runbook fixes.

## Deviations

- The step moved from Langfuse v3 to v4 after the first live run. Langfuse v4.93.0 rejected the version 3 trace events, and the runner still exited 0.
- `@opentelemetry/api` is 1.9.1 and the exporter packages are 0.223.2, because of peer limits.
- `gate-write` checks each target with and without the subshell restore. A write after a subshell `cd` that blocked before can still block.
- The branch's ADR and five of its backlog entries took new ids when the agent merged the initiative branch.

## Validation results

- The full suite passed in a clean clone before the merge of the initiative branch: 578 feature suites and 19 regression suites, with no failure.
- The live upload to a local Langfuse v4.93.0 server exited 0. Nobody has checked the traces in the web page.
- **No live brief run built anything.** Each session stopped at P0 on denied permissions. The runner scored the run folder that the clone already held, so the live scores measure no skill. Backlog entry 0000722 holds this fault from 0000642.
- Security review: 0 critical, 0 high, and 0 medium findings.

## Skipped phases

None.
