# Execution Plan - Guard advice and hook false positives

> Every requirement must be traceable to a user story or acceptance criterion.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Version:** 0.221.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-shell-guard-advice-names-what-a-script-may-hold.md](requirements/req-001-shell-guard-advice-names-what-a-script-may-hold.md) | The shell guard rule says a script never runs a blocked action |
| [req-002-scratch-repo-helper.md](requirements/req-002-scratch-repo-helper.md) | A helper builds a scratch repo under the suite scratch folder |
| [req-003-dispatch-standard-names-the-helper.md](requirements/req-003-dispatch-standard-names-the-helper.md) | The dispatch standard names the helper |
| [req-004-baseline-output-outside-the-worktree.md](requirements/req-004-baseline-output-outside-the-worktree.md) | The baseline output goes in `$TMPDIR` |
| [req-005-quoted-text-in-a-gh-call-passes.md](requirements/req-005-quoted-text-in-a-gh-call-passes.md) | Inert quoted text in a `gh pr` or `gh issue` call passes |
| [req-006-quoted-substitution-stays-blocked.md](requirements/req-006-quoted-substitution-stays-blocked.md) | A quoted substitution stays blocked |
| [req-007-other-commands-stay-blocked.md](requirements/req-007-other-commands-stay-blocked.md) | `sh -c`, `eval`, and other first words stay blocked |
| [req-008-separator-forms-stay-blocked.md](requirements/req-008-separator-forms-stay-blocked.md) | Parentheses, brace groups, and `case` patterns stay blocked |
| [req-009-redirect-and-brace-expansion-forms-stay-blocked.md](requirements/req-009-redirect-and-brace-expansion-forms-stay-blocked.md) | Redirect and brace expansion forms stay blocked |
| [req-010-ansi-c-quotes-stay-blocked.md](requirements/req-010-ansi-c-quotes-stay-blocked.md) | A segment with an ANSI-C quote keeps every quote in view. P3 added it after a security finding. |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Security | The guard blocks no fewer forms than today | 0 forms that blocked before and pass now, except inert quotes in a `gh pr` or `gh issue` segment | REQ-006 to REQ-009 |
| NFR-002 | Maintainability | Skill text stays under the cap | 1569 of 1720 lines or fewer, no skill edit | `cat ravintio-zero/skills/*/SKILL.md \| wc -l` |

## API Summary

None. The feature builds no API.

## Data Model Summary

None. The feature owns no data.

## Component Interactions

```mermaid
flowchart LR
    A[Bash call] -->|stdin| B[block-forced-add]
    B -->|quote skip for gh pr and gh issue| C[segment checks]
    D[unit] -->|runs| E[scratch-repo.sh]
```

## Test impact

Free lines under the cap: 151 of 1720. No unit edits a `SKILL.md`.

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry ids 0000766, 0000779, 0000682, 0000683 | none found | u-living-docs |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | u-text, u-helper, u-hook |
| Rule edit `rm-shell-guards` | `test-0000474-req-001-004-shell-section-and-guards.sh` | u-text |
| Rule edit `p0-start-baseline` | `test-0000559-req-001-baseline-first.sh`, `test-0000385-req-002-baseline-failures.sh`, `test-0000385-req-003-clean-clone.sh`, `test-0000626-req-001-baseline-timeout.sh`, `test-0000634-req-002-phase-text.sh` | u-text |
| Reference file edit | `test-0000151-req-011-orchestrator-references-split.sh` freezes the base lines of the orchestrator and `Discovery Start Actions`. It also reads the how-zero-works trace fixture `fixtures/how-zero-works-trace.tsv`. | u-text |
| Dispatch standard edit | `test-0000151-req-007-dispatch-model-tiers.sh`, `test-0000573-req-001-unit-report-fields.sh`, `test-0000386-req-002-unit-class-tier-effort.sh`, `test-0000885-req-001-003-refusal-text.sh` | u-text |
| Hook change | `test-0000317-req-002-block-forced-add.sh`, `test-0000357-req-002-wider-forced-add-guard.sh`, `test-0000393-req-002-forced-add-options.sh`, `test-0000357-req-003-forced-add-in-codex.sh`, `test-0000636-req-001-literal-add-paths.sh`, `test-0000035-req-001-hook-parity.sh` | u-hook |
| New test file | `test-0000164-req-008` style tests, `run-tests.sh`, `run-tests.ps1` if it lists suites, and the copy under `src/ravintio-zero/tests/` | u-text, u-helper, u-hook |
| New helper file | `ravintio-zero/tests/helpers/` has no listing test. The helper sources `git-isolation.sh`, and `test-0000614-req-002-runner-step-tmp.sh` pins the scratch folder. | u-helper |
| Anchor edit | byte cap suites that name `roadmap-standards.md` or `agent-dispatch-standards.md`, and `assert_` ratchet suites | u-text |
| Pack content | `test-0000042-req-010-pack-wording-allowlist.sh` and the repo-wide wording tests | u-text, u-helper, u-hook |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/standards/roadmap-standards.md` | c30f70f2 | u-text |
| `src/ravintio-zero/standards/agent-dispatch-standards.md` | e5cdda2c | u-text |
| `src/ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` | 34d70039 | u-text |
| `src/ravintio-zero/hooks/enforcement/block-forced-add.mjs` | 121914c1 | u-hook |
| `ravintio-zero/tests/helpers/scratch-repo.sh` | new | u-helper |
| `docs/decisions-index.md` | c30f70f2 | u-living-docs |
| `docs/architecture-overview.md` | bd0b0ec4 | u-living-docs |
| `docs/how-zero-works.md` | c30f70f2 | u-living-docs |
| `docs/adr/0409-forced-add-guard-skips-inert-quotes-in-gh-calls.md` | new | u-living-docs |

## Concurrency plan

Units in one batch run at the same time. A unit alone in its batch gives its reason. Each unit mirrors its pack edits from `src/ravintio-zero/` to `ravintio-zero/` and runs `sync-installed.mjs` for `.claude/`. One agent builds the units inline, because each unit is small.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| u-text | none | `roadmap-standards.md`, `agent-dispatch-standards.md`, and `orchestrator-p0-start-actions.md` in `src/ravintio-zero/` and `ravintio-zero/`, the installed copies under `.claude/`, and `test-0000886-req-001-guard-advice-text.sh` in both test trees | 1 | Each unit is small, so one agent builds them in order. | none |
| u-helper | u-text | `scratch-repo.sh` in both `tests/helpers/` trees and `test-0000886-req-002-scratch-repo-helper.sh` in both test trees | 2 | The dispatch text from u-text names the helper. | none |
| u-hook | u-helper | `block-forced-add.mjs` in `src/ravintio-zero/` and `ravintio-zero/`, the installed copy under `.claude/`, and `test-0000886-req-005-009-quoted-gh-text.sh` in both test trees | 3 | The suite reuses the helper from u-helper. | none |
| u-living-docs | u-text, u-helper, u-hook | `docs/decisions-index.md`, `docs/architecture-overview.md`, `docs/how-zero-works.md`, and the ADR status | 4 | The pass reads the finished text. | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Reference and standards files take the new text with no skill line growth. | The step frees lines in the same skill first. |
| A-002 | A `gh pr` or `gh issue` call runs no `git` through an inert quote. | A suite catches the form, and the step removes the skip for it. |

## Open Questions

None.
