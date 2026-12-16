---
title: "Execution Plan - Suite fixes"
summary: "Plan for initiative 0000876 step 25."
status: "active"
version: "0.1.0"
---
# Execution Plan - Suite fixes

**Feature:** 0000901-suite-fixes
**Version:** 0.229.0

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-rename-suite-scope.md](requirements/req-001-rename-suite-scope.md) | Scratch copies under `.t/` don't fail the rename suite |
| [req-002-handoff-suite-alone.md](requirements/req-002-handoff-suite-alone.md) | It gives the same result as under the runner |
| [req-003-repo-root-by-git.md](requirements/req-003-repo-root-by-git.md) | Each suite reads the real repo root |
| [req-004-one-scan-cap.md](requirements/req-004-one-scan-cap.md) | One edit is enough |
| [req-005-guard-suite-under-temp.md](requirements/req-005-guard-suite-under-temp.md) | The worktree guard suite passes under system temp |
| [req-006-scan-record-causes.md](requirements/req-006-scan-record-causes.md) | Fixtures match real records and restart paths |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Reliability | The full suite passes | 0 new failures against the baseline | CI |

## Test impact

The run edits no `SKILL.md`.

| Cause | Test | Unit |
|-------|------|------|
| Reference file edit | `test-0000567-req-001-002-size-cap-frozen-lines.sh` | U-1 |
| Diff reader bullet pins | `test-0000577-req-001-diff-reader-cause.sh`, `test-0000887-req-001-006-plan-scan-causes.sh` | U-2 keeps their text |
| Scan cap pin | `test-0000620-req-001-002-anchor-edit-cause.sh` reads the literal cap in other suites | U-1 updates the pin |
| Depth-based root | `test-0000017-req-003-phase-wave-sweep.sh`, `test-0000031-req-003-five-phases.sh`, `test-0000031-req-004-setup-execution.sh`, `test-0000034-req-005-006-housekeeping.sh`, `test-0000037-req-002-refresh-script-flags.sh`, `test-0000037-req-004-remove-old-folder.sh`, `test-0000037-req-005-override-phase-names.sh`, `test-0000042-req-003-run-mode-resume.sh`, `test-0000042-req-005-message-prefixes.sh`, `test-0000151-req-010-webfetch-via-subagent.sh`, `test-0000151-req-011-orchestrator-references-split.sh`, `test-0000151-req-014-chart-clarity-and-dependency-stop.sh`, `test-0000164-req-007-gate-write-doc-correction.sh`, `test-0000170-req-002-gherkin-criteria.sh`, `test-0000189-req-008-open-backlog-entries.sh`, `test-0000314-req-003-suite-keeps-step-logs.sh`, `test-0000358-req-001-question-status.sh`, `test-0000507-req-001-hook-check.sh`, `test-0000547-req-001-002-index-rebuild-rule.sh`, `test-0000635-req-003-resume-reference.sh`, `test-0000641-req-007-docs.sh`, `test-0000748-req-003-005-006-text.sh`, `test-0000840-req-004-heartbeat-running-suite.sh` | U-1 |
| Literal scan cap | `test-0000383-req-001-005-test-impact-causes.sh`, `test-0000567-req-001-002-size-cap-frozen-lines.sh`, `test-0000568-req-001-prose-rewrite-cause.sh`, `test-0000569-req-001-pack-content-cause.sh`, `test-0000570-req-001-sibling-copy-line.sh`, `test-0000571-req-001-skill-wide-grep-pin.sh`, `test-0000577-req-001-diff-reader-cause.sh`, `test-0000620-req-001-002-anchor-edit-cause.sh`, `test-0000627-req-001-new-test-source-copy.sh`, `test-0000628-req-001-renumbered-list-cause.sh`, `test-0000741-req-001-003-new-scan-causes.sh`, `test-0000887-req-001-006-plan-scan-causes.sh`, `test-0000888-req-001-003-plan-scan-doc-reader-causes.sh` | U-1 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | U-2 |
| New test file | `test-0000164-req-008`, `test-0000314-req-003-suite-keeps-step-logs.sh` | U-1, U-2 |
| Path move | none found | U-1 |
| Regression copies | none found | U-1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/ravintio-zero/tests/test-0000031-req-001-rename.sh | c269f565 | U-1 |
| ravintio-zero/tests/test-0000031-req-001-rename.sh | c269f565 | U-1 |
| src/ravintio-zero/tests/test-0000493-req-001-003-handoff.sh | 9319802a | U-1 |
| ravintio-zero/tests/test-0000493-req-001-003-handoff.sh | 9319802a | U-1 |
| src/ravintio-zero/tests/test-0000842-req-011-016-gate-write-worktree.mjs | 121914c1 | U-1 |
| ravintio-zero/tests/test-0000842-req-011-016-gate-write-worktree.mjs | 121914c1 | U-1 |
| src/ravintio-zero/tests/helpers/assert.sh | 0d90ea72 | U-1 |
| ravintio-zero/tests/helpers/assert.sh | 0d90ea72 | U-1 |
| src/ravintio-zero/tests/test-0000901-req-001-005-suite-fixes.sh | new | U-1 |
| ravintio-zero/tests/test-0000901-req-001-005-suite-fixes.sh | new | U-1 |
| src/ravintio-zero/tests/test-0000017-req-003-phase-wave-sweep.sh | bba6bd0f | U-1 |
| ravintio-zero/tests/test-0000017-req-003-phase-wave-sweep.sh | bba6bd0f | U-1 |
| src/ravintio-zero/tests/test-0000031-req-003-five-phases.sh | c269f565 | U-1 |
| ravintio-zero/tests/test-0000031-req-003-five-phases.sh | 23c256d6 | U-1 |
| src/ravintio-zero/tests/test-0000031-req-004-setup-execution.sh | c269f565 | U-1 |
| ravintio-zero/tests/test-0000031-req-004-setup-execution.sh | d9e3ba53 | U-1 |
| src/ravintio-zero/tests/test-0000034-req-005-006-housekeeping.sh | bba6bd0f | U-1 |
| ravintio-zero/tests/test-0000034-req-005-006-housekeeping.sh | bba6bd0f | U-1 |
| src/ravintio-zero/tests/test-0000037-req-002-refresh-script-flags.sh | c269f565 | U-1 |
| ravintio-zero/tests/test-0000037-req-002-refresh-script-flags.sh | 5b62e0bd | U-1 |
| src/ravintio-zero/tests/test-0000037-req-004-remove-old-folder.sh | 9320c047 | U-1 |
| ravintio-zero/tests/test-0000037-req-004-remove-old-folder.sh | 9320c047 | U-1 |
| src/ravintio-zero/tests/test-0000037-req-005-override-phase-names.sh | f550e160 | U-1 |
| ravintio-zero/tests/test-0000037-req-005-override-phase-names.sh | f550e160 | U-1 |
| src/ravintio-zero/tests/test-0000042-req-003-run-mode-resume.sh | f8f8fdc0 | U-1 |
| ravintio-zero/tests/test-0000042-req-003-run-mode-resume.sh | f8f8fdc0 | U-1 |
| src/ravintio-zero/tests/test-0000042-req-005-message-prefixes.sh | f8f8fdc0 | U-1 |
| ravintio-zero/tests/test-0000042-req-005-message-prefixes.sh | f8f8fdc0 | U-1 |
| src/ravintio-zero/tests/test-0000151-req-010-webfetch-via-subagent.sh | bba6bd0f | U-1 |
| ravintio-zero/tests/test-0000151-req-010-webfetch-via-subagent.sh | bba6bd0f | U-1 |
| src/ravintio-zero/tests/test-0000151-req-011-orchestrator-references-split.sh | bba6bd0f | U-1 |
| ravintio-zero/tests/test-0000151-req-011-orchestrator-references-split.sh | bba6bd0f | U-1 |
| src/ravintio-zero/tests/test-0000151-req-014-chart-clarity-and-dependency-stop.sh | 01cb811c | U-1 |
| ravintio-zero/tests/test-0000151-req-014-chart-clarity-and-dependency-stop.sh | 01cb811c | U-1 |
| src/ravintio-zero/tests/test-0000164-req-007-gate-write-doc-correction.sh | f8f8fdc0 | U-1 |
| ravintio-zero/tests/test-0000164-req-007-gate-write-doc-correction.sh | f8f8fdc0 | U-1 |
| src/ravintio-zero/tests/test-0000170-req-002-gherkin-criteria.sh | bba6bd0f | U-1 |
| ravintio-zero/tests/test-0000170-req-002-gherkin-criteria.sh | bba6bd0f | U-1 |
| src/ravintio-zero/tests/test-0000189-req-008-open-backlog-entries.sh | f8f8fdc0 | U-1 |
| ravintio-zero/tests/test-0000189-req-008-open-backlog-entries.sh | f8f8fdc0 | U-1 |
| src/ravintio-zero/tests/test-0000314-req-003-suite-keeps-step-logs.sh | c269f565 | U-1 |
| ravintio-zero/tests/test-0000314-req-003-suite-keeps-step-logs.sh | 2e873d35 | U-1 |
| src/ravintio-zero/tests/test-0000358-req-001-question-status.sh | f8f8fdc0 | U-1 |
| ravintio-zero/tests/test-0000358-req-001-question-status.sh | f8f8fdc0 | U-1 |
| src/ravintio-zero/tests/test-0000507-req-001-hook-check.sh | a37f5239 | U-1 |
| ravintio-zero/tests/test-0000507-req-001-hook-check.sh | a37f5239 | U-1 |
| src/ravintio-zero/tests/test-0000547-req-001-002-index-rebuild-rule.sh | b12e26a2 | U-1 |
| ravintio-zero/tests/test-0000547-req-001-002-index-rebuild-rule.sh | b12e26a2 | U-1 |
| src/ravintio-zero/tests/test-0000635-req-003-resume-reference.sh | 121914c1 | U-1 |
| ravintio-zero/tests/test-0000635-req-003-resume-reference.sh | 121914c1 | U-1 |
| src/ravintio-zero/tests/test-0000641-req-007-docs.sh | 6ed19886 | U-1 |
| ravintio-zero/tests/test-0000641-req-007-docs.sh | 6ed19886 | U-1 |
| src/ravintio-zero/tests/test-0000748-req-003-005-006-text.sh | 92c7b643 | U-1 |
| ravintio-zero/tests/test-0000748-req-003-005-006-text.sh | 92c7b643 | U-1 |
| src/ravintio-zero/tests/test-0000840-req-004-heartbeat-running-suite.sh | 34d70039 | U-1 |
| ravintio-zero/tests/test-0000840-req-004-heartbeat-running-suite.sh | 34d70039 | U-1 |
| src/ravintio-zero/tests/test-0000383-req-001-005-test-impact-causes.sh | 013a9065 | U-1 |
| ravintio-zero/tests/test-0000383-req-001-005-test-impact-causes.sh | 013a9065 | U-1 |
| src/ravintio-zero/tests/test-0000567-req-001-002-size-cap-frozen-lines.sh | 013a9065 | U-1 |
| ravintio-zero/tests/test-0000567-req-001-002-size-cap-frozen-lines.sh | 013a9065 | U-1 |
| src/ravintio-zero/tests/test-0000568-req-001-prose-rewrite-cause.sh | 013a9065 | U-1 |
| ravintio-zero/tests/test-0000568-req-001-prose-rewrite-cause.sh | 013a9065 | U-1 |
| src/ravintio-zero/tests/test-0000569-req-001-pack-content-cause.sh | 013a9065 | U-1 |
| ravintio-zero/tests/test-0000569-req-001-pack-content-cause.sh | 013a9065 | U-1 |
| src/ravintio-zero/tests/test-0000570-req-001-sibling-copy-line.sh | 013a9065 | U-1 |
| ravintio-zero/tests/test-0000570-req-001-sibling-copy-line.sh | 013a9065 | U-1 |
| src/ravintio-zero/tests/test-0000571-req-001-skill-wide-grep-pin.sh | 013a9065 | U-1 |
| ravintio-zero/tests/test-0000571-req-001-skill-wide-grep-pin.sh | 013a9065 | U-1 |
| src/ravintio-zero/tests/test-0000577-req-001-diff-reader-cause.sh | 013a9065 | U-1 |
| ravintio-zero/tests/test-0000577-req-001-diff-reader-cause.sh | 013a9065 | U-1 |
| src/ravintio-zero/tests/test-0000620-req-001-002-anchor-edit-cause.sh | 013a9065 | U-1 |
| ravintio-zero/tests/test-0000620-req-001-002-anchor-edit-cause.sh | 013a9065 | U-1 |
| src/ravintio-zero/tests/test-0000627-req-001-new-test-source-copy.sh | 013a9065 | U-1 |
| ravintio-zero/tests/test-0000627-req-001-new-test-source-copy.sh | 013a9065 | U-1 |
| src/ravintio-zero/tests/test-0000628-req-001-renumbered-list-cause.sh | 013a9065 | U-1 |
| ravintio-zero/tests/test-0000628-req-001-renumbered-list-cause.sh | 013a9065 | U-1 |
| src/ravintio-zero/tests/test-0000741-req-001-003-new-scan-causes.sh | 013a9065 | U-1 |
| ravintio-zero/tests/test-0000741-req-001-003-new-scan-causes.sh | 013a9065 | U-1 |
| src/ravintio-zero/tests/test-0000887-req-001-006-plan-scan-causes.sh | 70ba8e6f | U-1 |
| ravintio-zero/tests/test-0000887-req-001-006-plan-scan-causes.sh | 70ba8e6f | U-1 |
| src/ravintio-zero/tests/test-0000888-req-001-003-plan-scan-doc-reader-causes.sh | 826146d4 | U-1 |
| ravintio-zero/tests/test-0000888-req-001-003-plan-scan-doc-reader-causes.sh | 826146d4 | U-1 |
| src/ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md | 3e660418 | U-2 |
| ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md | 3e660418 | U-2 |
| src/ravintio-zero/tests/test-0000901-req-006-scan-record-causes.sh | new | U-2 |
| ravintio-zero/tests/test-0000901-req-006-scan-record-causes.sh | new | U-2 |
| docs/how-zero-works.md | c3e164ac | U-3 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U-1 | none | src/ravintio-zero/tests/test-0000031-req-001-rename.sh, ravintio-zero/tests/test-0000031-req-001-rename.sh, src/ravintio-zero/tests/test-0000493-req-001-003-handoff.sh, ravintio-zero/tests/test-0000493-req-001-003-handoff.sh, src/ravintio-zero/tests/test-0000842-req-011-016-gate-write-worktree.mjs, ravintio-zero/tests/test-0000842-req-011-016-gate-write-worktree.mjs, src/ravintio-zero/tests/helpers/assert.sh, ravintio-zero/tests/helpers/assert.sh, src/ravintio-zero/tests/test-0000901-req-001-005-suite-fixes.sh, ravintio-zero/tests/test-0000901-req-001-005-suite-fixes.sh, src/ravintio-zero/tests/test-0000017-req-003-phase-wave-sweep.sh, ravintio-zero/tests/test-0000017-req-003-phase-wave-sweep.sh, src/ravintio-zero/tests/test-0000031-req-003-five-phases.sh, ravintio-zero/tests/test-0000031-req-003-five-phases.sh, src/ravintio-zero/tests/test-0000031-req-004-setup-execution.sh, ravintio-zero/tests/test-0000031-req-004-setup-execution.sh, src/ravintio-zero/tests/test-0000034-req-005-006-housekeeping.sh, ravintio-zero/tests/test-0000034-req-005-006-housekeeping.sh, src/ravintio-zero/tests/test-0000037-req-002-refresh-script-flags.sh, ravintio-zero/tests/test-0000037-req-002-refresh-script-flags.sh, src/ravintio-zero/tests/test-0000037-req-004-remove-old-folder.sh, ravintio-zero/tests/test-0000037-req-004-remove-old-folder.sh, src/ravintio-zero/tests/test-0000037-req-005-override-phase-names.sh, ravintio-zero/tests/test-0000037-req-005-override-phase-names.sh, src/ravintio-zero/tests/test-0000042-req-003-run-mode-resume.sh, ravintio-zero/tests/test-0000042-req-003-run-mode-resume.sh, src/ravintio-zero/tests/test-0000042-req-005-message-prefixes.sh, ravintio-zero/tests/test-0000042-req-005-message-prefixes.sh, src/ravintio-zero/tests/test-0000151-req-010-webfetch-via-subagent.sh, ravintio-zero/tests/test-0000151-req-010-webfetch-via-subagent.sh, src/ravintio-zero/tests/test-0000151-req-011-orchestrator-references-split.sh, ravintio-zero/tests/test-0000151-req-011-orchestrator-references-split.sh, src/ravintio-zero/tests/test-0000151-req-014-chart-clarity-and-dependency-stop.sh, ravintio-zero/tests/test-0000151-req-014-chart-clarity-and-dependency-stop.sh, src/ravintio-zero/tests/test-0000164-req-007-gate-write-doc-correction.sh, ravintio-zero/tests/test-0000164-req-007-gate-write-doc-correction.sh, src/ravintio-zero/tests/test-0000170-req-002-gherkin-criteria.sh, ravintio-zero/tests/test-0000170-req-002-gherkin-criteria.sh, src/ravintio-zero/tests/test-0000189-req-008-open-backlog-entries.sh, ravintio-zero/tests/test-0000189-req-008-open-backlog-entries.sh, src/ravintio-zero/tests/test-0000314-req-003-suite-keeps-step-logs.sh, ravintio-zero/tests/test-0000314-req-003-suite-keeps-step-logs.sh, src/ravintio-zero/tests/test-0000358-req-001-question-status.sh, ravintio-zero/tests/test-0000358-req-001-question-status.sh, src/ravintio-zero/tests/test-0000507-req-001-hook-check.sh, ravintio-zero/tests/test-0000507-req-001-hook-check.sh, src/ravintio-zero/tests/test-0000547-req-001-002-index-rebuild-rule.sh, ravintio-zero/tests/test-0000547-req-001-002-index-rebuild-rule.sh, src/ravintio-zero/tests/test-0000635-req-003-resume-reference.sh, ravintio-zero/tests/test-0000635-req-003-resume-reference.sh, src/ravintio-zero/tests/test-0000641-req-007-docs.sh, ravintio-zero/tests/test-0000641-req-007-docs.sh, src/ravintio-zero/tests/test-0000748-req-003-005-006-text.sh, ravintio-zero/tests/test-0000748-req-003-005-006-text.sh, src/ravintio-zero/tests/test-0000840-req-004-heartbeat-running-suite.sh, ravintio-zero/tests/test-0000840-req-004-heartbeat-running-suite.sh, src/ravintio-zero/tests/test-0000383-req-001-005-test-impact-causes.sh, ravintio-zero/tests/test-0000383-req-001-005-test-impact-causes.sh, src/ravintio-zero/tests/test-0000567-req-001-002-size-cap-frozen-lines.sh, ravintio-zero/tests/test-0000567-req-001-002-size-cap-frozen-lines.sh, src/ravintio-zero/tests/test-0000568-req-001-prose-rewrite-cause.sh, ravintio-zero/tests/test-0000568-req-001-prose-rewrite-cause.sh, src/ravintio-zero/tests/test-0000569-req-001-pack-content-cause.sh, ravintio-zero/tests/test-0000569-req-001-pack-content-cause.sh, src/ravintio-zero/tests/test-0000570-req-001-sibling-copy-line.sh, ravintio-zero/tests/test-0000570-req-001-sibling-copy-line.sh, src/ravintio-zero/tests/test-0000571-req-001-skill-wide-grep-pin.sh, ravintio-zero/tests/test-0000571-req-001-skill-wide-grep-pin.sh, src/ravintio-zero/tests/test-0000577-req-001-diff-reader-cause.sh, ravintio-zero/tests/test-0000577-req-001-diff-reader-cause.sh, src/ravintio-zero/tests/test-0000620-req-001-002-anchor-edit-cause.sh, ravintio-zero/tests/test-0000620-req-001-002-anchor-edit-cause.sh, src/ravintio-zero/tests/test-0000627-req-001-new-test-source-copy.sh, ravintio-zero/tests/test-0000627-req-001-new-test-source-copy.sh, src/ravintio-zero/tests/test-0000628-req-001-renumbered-list-cause.sh, ravintio-zero/tests/test-0000628-req-001-renumbered-list-cause.sh, src/ravintio-zero/tests/test-0000741-req-001-003-new-scan-causes.sh, ravintio-zero/tests/test-0000741-req-001-003-new-scan-causes.sh, src/ravintio-zero/tests/test-0000887-req-001-006-plan-scan-causes.sh, ravintio-zero/tests/test-0000887-req-001-006-plan-scan-causes.sh, src/ravintio-zero/tests/test-0000888-req-001-003-plan-scan-doc-reader-causes.sh, ravintio-zero/tests/test-0000888-req-001-003-plan-scan-doc-reader-causes.sh | 1 | Suite edits are too small for a subagent | none |
| U-2 | U-1 | src/ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md, ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md, src/ravintio-zero/tests/test-0000901-req-006-scan-record-causes.sh, ravintio-zero/tests/test-0000901-req-006-scan-record-causes.sh | 2 | Its cap check reads the helper from U-1 | none |
| U-3 | U-2 | docs/how-zero-works.md | 3 | The doc records what U-2 changed | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Each suite runs inside a git checkout | The repo root lookup fails |

## Open Questions

None.
