---
title: "Discovery - 0000885-refused-writes-and-strict-mode"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000885-refused-writes-and-strict-mode

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source |
| Git pre-flight | `feat/0000885-refused-writes-and-strict-mode`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.212.0`
- Prior features (`plan/_archive/`): the latest is 0000877 (skill line cap leaves headroom), after 0000840 and 0000842.
- Constraining ADRs: ADR-0398 (`gate-write` keeps steps in their worktree), ADR-0344 (suite marker silences strict mode), ADR-0386 (suite reuse).
- Component / data-ownership map: one component, `ravintio-zero`, with the source in `src/ravintio-zero/` mirrored to `ravintio-zero/`.

## Step findings

- Backlog entry 0000803: a subagent wrote and ran a probe script by heredoc under `/tmp` while its step held an open `Blocked:` line. The entry wants three changes:
  - An open-stop check in subagent prompts.
  - The heredoc, `tee`, and redirect routes named in `hook-enforcement.md`.
  - Bypass cases in the plan rule for `gate-write` changes.
- Backlog entry 0000789: the strict ack prompt during a clean clone run writes a tracked file, and `suite-reuse.mjs check` then refuses the saved run. The chart row for step 9 allows a clearer message only and no quiet path.
- Backlog entry 0000802: a step session with no `session_id` at P0 writes a timestamp to `plan/.orchestrator-ack`. A later task notification then fires the strict banner. The chart row allows a clearer message only.
- Backlog entry 0000769: already built. Commit 121914c1 (0000842, ADR-0398) makes `gate-write` exit 2 for a step-session write outside the worktree. The suite `test-0000842-req-011-016-gate-write-worktree` covers it. P0 closes the entry.
- Decision rows: 17 rows name step 9 (16 general rows and the strict-mode row). The log applies each.
- Hook code: `check-orchestrator-presence.mjs` owns the banner. `gate-write.mjs` owns the write gate. `/tmp` is an allowed folder in a step session.
- Baseline run: started in a clean clone at 2026-12-13T12:45:01Z. Output in `.t/baseline.out`.
