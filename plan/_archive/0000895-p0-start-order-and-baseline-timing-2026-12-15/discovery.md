---
title: "Discovery - 0000895-p0-start-order-and-baseline-timing"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000895-p0-start-order-and-baseline-timing

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source. Assumed without asking. |
| Git pre-flight | `feat/0000895-p0-start-order-and-baseline-timing`, cut by the initiative driver from the initiative branch. The human confirmation is not asked in a step session. |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.223.0`
- Prior features (`plan/_archive/`): 0000898, 0000890, 0000888, 0000886, 0000884 and earlier runs of initiative 0000876.
- Constraining ADRs (unless superseded): none read for this change.
- Component / data-ownership map (`docs/`): the pack component `src/ravintio-zero/` owns the scripts, standards, skills, and tests. `ravintio-zero/` is the installed copy and holds identical files at the base commit.

## Findings for this step

- Step 19 of initiative 0000876 builds four backlog entries: 0000668, 0000685, 0000714, and 0000790.
- Entry 0000714: Discovery Start Actions step 6 already says the sentinel needs a call of its own. It does not say the same for `plan/.feature-id`, `plan/.run-mode`, and `plan/.run-speed`. It does not name the Write tool. The existing text covers part of the entry.
- Entry 0000790: `build-log-check.mjs` has no check that ties a `Run mode:` or `Run speed:` line to its run file.
- Entry 0000685: no rule asks a step to log when a background suite run ends.
- Entry 0000668: `baseline-failures.mjs` reads only runner output. A CI log line carries a timestamp prefix that stops the `Failed suites:` match.
- The chart row for a full local suite run already leaves the full run to CI. No entry widens a guard.
- The first baseline launch wrote to the step temp folder under the worktree. The `gate-write` hook blocked it before the design existed. The step moved the output to `/tmp`. This repeats the cause of entry 0000714 and is the evidence for REQ-001.
- No queue folder exists at `plan/.initiative-queue/`.
- `plan/.orchestrator-strict` exists. The step writes `plan/.orchestrator-ack` in the discovery commit.
