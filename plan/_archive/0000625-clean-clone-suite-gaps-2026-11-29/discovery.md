---
title: "Discovery - 0000625-clean-clone-suite-gaps"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000625-clean-clone-suite-gaps

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | `feat/0000625-clean-clone-suite-gaps`, cut by the driver from the initiative branch. The human confirmation does not apply to an initiative step. |
| Skills inbox | `empty` (`ravintio-zero/skills-inbox/` is absent) |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`): `0.162.0`
- Prior features (`plan/_archive/`): 0000632 (step 19) is the closest precedent for a pack text and test change.
- Constraining ADRs (unless superseded): ADR-0352 (private step scratch folder, no deletes by name in shared temp folders)
- Component / data-ownership map (`docs/`): the `ravintio-zero` component owns the pack files and tests. `src/ravintio-zero/` and `ravintio-zero/` hold identical copies.

## Step findings

- Source: backlog entry 0000585, listed on the step 12 row.
- Three suites fail in a clean clone and pass in the working tree:
  - `test-0000037-req-004-remove-old-folder.sh` expects `core.hooksPath` to read `ravintio-zero/hooks`. A fresh clone sets none. The suite skips this check only if `CI` has a value.
  - `test-0000318-req-004-merge-guard-pinned.sh` AC-3 diffs `merge-guard.mjs` against `origin/initiative/0000312-guards-history-and-test-noise`. The main repo keeps that branch locally, so a clone holds the ref. The file has changed since, so the diff is not empty.
  - `test-0000450-req-004-report-format.sh` sets `REPO_DIR="$ZERO_DIR/../.."`. `ZERO_DIR` is `ravintio-zero/`, so the path leaves the repo and `docs/` reads empty.
- Decision rows for step 12: 8 rows from `decision-rows.mjs list --step 12`. The `1-11` known-baseline row does not name step 12. None change the work.
- Queue items for step 12: none (`initiative-queue.mjs list --step 12` printed nothing).
- Strict mode: `plan/.orchestrator-strict` exists.
- Baseline: `clean-clone-test.mjs` started at 2026-11-29T20:22:05Z in the background.
- Hook note: `gate-write` blocks a redirect into an in-project path before `design.md` exists. The baseline output goes to `$TMPDIR/step12/baseline.txt`, because a variable target passes.
