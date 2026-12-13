# Execution Plan - Refused writes and strict mode

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000885-refused-writes-and-strict-mode
**Version:** 0.213.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-open-stop-check-in-subagent-prompts.md](requirements/req-001-open-stop-check-in-subagent-prompts.md) | The dispatch standard names the open-stop check |
| [req-002-refusal-covers-every-route.md](requirements/req-002-refusal-covers-every-route.md) | A refusal covers every route to a write |
| [req-003-plan-bypass-forms-for-write-routes.md](requirements/req-003-plan-bypass-forms-for-write-routes.md) | The plan bypass rule lists the write routes |
| [req-004-strict-banner-names-its-cause.md](requirements/req-004-strict-banner-names-its-cause.md) | The strict banner names its cause |
| [req-005-strict-banner-states-the-ack-effect.md](requirements/req-005-strict-banner-states-the-ack-effect.md) | The banner states the ack effect and adds no quiet path |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | The strict hook adds no silence | 0 new conditions that print nothing | REQ-005 AC-3 |
| NFR-002 | Maintainability | Skill text stays under the cap | 1564 of 1720 lines or fewer, no skill edit | `cat ravintio-zero/skills/*/SKILL.md \| wc -l` |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature owns no data.

## Component Interactions

```mermaid
flowchart LR
    A[dispatching agent] -->|reads| B[build log]
    C[strict hook] -->|prints| D[banner]
```

## Test impact

Free lines under the cap: 156 of 1720. No unit edits a `SKILL.md`.

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry ids 0000803, 0000789, 0000802, 0000769 | none found | u-living-docs |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | u-text, u-banner |
| Skill-text budget | none found, no `SKILL.md` edit | u-text |
| Reference file edit | `test-0000151-req-011-orchestrator-references-split.sh` freezes orchestrator lines only. The plan reference has no frozen-line test. | u-text |
| New test file | `test-0000164-req-008` style tests, `run-tests.sh`, `run-tests.ps1`, and the copy under `src/ravintio-zero/tests/` | u-text, u-banner |
| Rule edit | `test-0000742-req-001-003-plan-rules.sh` (`assert_rule plan-guard-bypass-separators`), `test-0000736-req-001-hook-block-rule.sh` (`ob-hook-write-route`, `ob-hook-after-block`) | u-text |
| Anchor edit | byte cap suites that name `hook-enforcement.md`: `test-0000245-req-001-hook-enforcement-reference.sh`, and `assert_` ratchet suites | u-text |
| Hook change | `test-0000548-req-001-suite-marker.sh`, `test-0000205-req-002-ack-and-trigger-hooks.sh`, `test-0000218-req-001-002-skill-owner-banner.sh`, `test-0000320-req-001-once-per-session.sh`, `test-0000399-req-007-coordinator-hooks.sh`, `test-0000009-rail-tightening.sh` | u-banner |
| Fixture-pinned line | none found in `ravintio-zero/tests/fixtures/` for the banner text | u-banner |
| Dispatch skeleton edit | `test-0000151-req-007-dispatch-model-tiers.sh` pins `model: "haiku"` and stays valid | u-text |
| New pack content | `test-0000042-req-010-pack-wording-allowlist.sh` and the repo-wide wording tests | u-text, u-banner |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/standards/agent-dispatch-standards.md` | 121914c1 | u-text |
| `src/ravintio-zero/standards/hook-enforcement.md` | 121914c1 | u-text |
| `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | f550e160 | u-text |
| `src/ravintio-zero/hooks/enforcement/check-orchestrator-presence.mjs` | a885206b | u-banner |
| `docs/decisions-index.md` | f550e160 | u-living-docs |
| `docs/architecture-overview.md` | f550e160 | u-living-docs |
| `docs/adr/0402-strict-banner-explains-itself-with-no-quiet-path.md` | new | u-living-docs |

## Concurrency plan

Units in one batch run at the same time. A unit alone in its batch gives its reason. Each unit mirrors its pack edits from `src/ravintio-zero/` to `ravintio-zero/` and runs `sync-installed.mjs` for `.claude/`. One agent builds the units inline, because each unit is small.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| u-text | none | `agent-dispatch-standards.md`, `hook-enforcement.md`, `plan-rules.md` in `src/ravintio-zero/` and `ravintio-zero/`, the installed copy under `.claude/`, and `test-0000885-req-001-003-refusal-text.sh` in both test trees | 1 | Each unit is small, so one agent builds them in order. | none |
| u-banner | u-text | `check-orchestrator-presence.mjs` in `src/ravintio-zero/` and `ravintio-zero/`, the installed copy under `.claude/`, and `test-0000885-req-004-005-strict-banner.sh` in both test trees | 2 | The unit shares the test registration step with u-text. | none |
| u-living-docs | u-text, u-banner | `docs/decisions-index.md`, `docs/architecture-overview.md`, `docs/adr/0401-*.md` status | 3 | The pass reads the finished text. | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Reference and standards files take the new rule text with no skill line growth. | The step frees lines in the same skill first. |
| A-002 | The strict hook exits 0 in every path. | A suite fails and the step restores the exit path. |

## Open Questions

None.
