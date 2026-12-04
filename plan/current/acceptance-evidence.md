# Acceptance evidence - 0000643-langfuse-skill-evaluation

## Checks

- Full suite in a clean clone after the P3 fixes: 578 feature suites and 19 regression suites passed, 0 failed.
- `baseline-failures.mjs check` on that output exits 0. No new failure and no inherited suite.
- The clean clone holds no npm package, so the real client tests skip there. The REQ-007 suite passed 25 of 25 checks locally with the packages installed.
- `consistency-check.mjs`, `sync-installed.mjs --check`, `prose-check.mjs check`, `archetype-gates.mjs`, and `initiative-queue.mjs check --step 30` exit 0.
- OS gap: local macos, CI ubuntu, windows.
- Self-corrections: 2 cycles after the 2026-12-04 rerun. The consistency check found four criteria on REQ-005. The security review found the fixes below.

## Security

- 0 critical, 0 high, 0 medium, and 13 low findings in the v4 rework. See `security-report.md`.
- Accepted: F-04, because the child process runs as the same user.
- Accepted: F-09, a subshell inside a `case` arm, which passed before too.
- Accepted: F-12, because a redirect carries the public key.
- The step fixed F-11 on the score route. A 200 page on the trace route alone still passes.

## Execution evidence

- The real version 6 packages ran against a stub server. Traces went to `/api/public/otel/v1/traces` and scores to `/api/public/scores`. Nothing went to `/api/public/ingestion` or a `dataset-run-items` route.
- A 207 with a rejected score, a 400 on the trace route, and a partial success each exit 1 with the server message.
- Two briefs gave two traces with the skill, commit, and model tags and one shared experiment.
- The guide override, read by `docker compose config` against the Compose file on Langfuse `main`, binds every host port to `127.0.0.1`.
- Live run on 2026-12-04: the runner exited 0 against the human's Langfuse v4.93.0 server, at a cost of 3.14 USD.
- Not verifiable here: the traces in the web page, because the v4 read API returns 404 in `events_only` mode.
- **Failed:** no live brief run built anything. All sessions in both live runs stopped at P0 on denied permissions.
- The runner scored the `plan/current` that each clone held (`ravintio-zero/scripts/eval-run.mjs`, `findRunFolder`). The scores of 100 and 80 measure no skill.
- The fallback arrived with 0000642. Backlog entry 0000704 holds it, and `docs/langfuse-local-install.md` warns the reader.

## Deviations

- `@opentelemetry/api` is 1.9.1 and the exporter packages are 0.223.2, because of peer limits.
- `gate-write` checks each target with and without the subshell restore. A write after a subshell `cd` that blocked before can still block.
- ADR-0375 changed in place, because it has not shipped.
- A throwaway second Langfuse stack did not start in the 2 GB Docker memory. The ClickHouse container of the human's stack restarted once during that attempt. The agent removed the second stack and its volumes. The human's stack then answered `OK` on version 4.93.0.

## Docs edit pass

- Changed docs: `docs/langfuse-local-install.md`, `docs/architecture-overview.md`, and ADR-0375. 1 cycle. Final `prose-check.mjs` exit code 0.

## Queue items

- `flaky-late-reply-wait` and `step-guard-evasion` are backlog entries 0000699 and 0000700.
- `gate-write-subshell-cd` is REQ-005. `langfuse-install-doc` is REQ-006.
- `langfuse-v4-otel` is REQ-007 and the revised REQ-001. `langfuse-runbook-zsh-and-folder` is REQ-008.
- `docs/langfuse-local-install.md` needs a how-to manifest. Step 31 adds doc manifests.

## Human stop

- Resolved on 2026-12-04. The live upload passed. The criterion "one Langfuse trace per brief, tagged with skill, commit, and model" rests on the accepted upload and the REQ-001 capture test.
- `step-30-finish` is the queue item for the close of this step.
