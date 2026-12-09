---
title: "Discovery - 0000753-trace-process-reference"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000753-trace-process-reference

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source. This is the only signal, so the mode is assumed. |
| Git pre-flight | `feat/0000753-trace-process-reference`, cut by the driver from the initiative branch. The pre-flight question is skipped in an initiative step. |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.208.0`. The step bump is minor, so the plan version is `0.209.0`.
- Prior features (`plan/_archive/`): the latest are 0000750 to 0000752 from 2026-12-06. Feature 0000646-how-zero-works created `docs/how-zero-works.md`.
- Constraining ADRs: the ADR counter holds 0394. ADR 0393 is the latest.
- Component map: one component, `ravintio-zero`. The pack holds two identical trees, `src/ravintio-zero/` and `ravintio-zero/`.
- Repo instructions (`ravintio-overrides/instructions/`): four files. They cover local git only, subagent decomposition, ship push and PR, and the standing setup refresh approval.
- Backlog entry: 0000728 asks that each step in `docs/how-zero-works.md` map to a rule anchor in a skill or standard. A suite fails a step whose anchor is missing or whose rule text changes.
- Existing check: `test-0000646-req-001-how-zero-works.sh` checks the shape and wording of the doc. It does not read the sources.
- Existing anchor machinery: `<!-- rule: {id} -->` anchors, `rule_text` and `assert_rule` in `tests/helpers/assert.sh`, and `test-0000380-req-002-rule-anchors.sh`. The doc holds 59 steps.
- Decisions rows: 14 rows name step 20. See the build log.
- Baseline run: started 2026-12-06T13:35:07Z in a clean clone.
