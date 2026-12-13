---
title: "Discovery - 0000877-skill-line-cap-leaves-headroom"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000877-skill-line-cap-leaves-headroom

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source |
| Git pre-flight | `feat/0000877-skill-line-cap-leaves-headroom`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.211.0`
- Prior features (`plan/_archive/`): the latest are 0000840 (driver watcher report stops), 0000842 (docs stay current and guards cover step writes), and 0000753 (trace process reference).
- Constraining ADRs: none bear on skill file layout.
- Component / data-ownership map: one component, `ravintio-zero`, with the source in `src/ravintio-zero/` mirrored to `ravintio-zero/`.

## Step findings

- Backlog entry: 0000787. All skill files hold exactly 1720 of 1720 lines. The cap suites fail on the next added line.
- The cap lives in two pinned tests per tree: `test-0000384-skill-text.sh` and `test-0000743-req-001-002-p2-checks.sh`. Thirteen test files name 1720 in total.
- Rule anchors resolve by a scan of `skills/`, `standards/`, and `templates/` in `rule_text` (`tests/helpers/assert.sh`). A rule that moves to a `references/` file keeps its anchor.
- Largest skills: `ravintio-ship` 229 lines, `ravintio-plan` 213, `ravintio-implement` 195, `ravintio-validate-and-accept` 168. `ravintio-ship` has no `references/` folder.
- Chart decision for this step: move rule text into reference files. Keep every rule anchor and never raise the cap.
- Baseline run: started in a clean clone at 2026-12-13T01:45:00Z.
