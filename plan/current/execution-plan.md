# Execution Plan - Docs stay current and guards cover step writes

> Every requirement traces to a user story in the brief.

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Version:** 0.211.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

Functional requirements sit in `plan/current/requirements/`, one user story per file.

| File | Requirement |
|------|------------|
| [req-001-about-fields.md](requirements/req-001-about-fields.md) | The merge queue writes the feature id and date to the about page |
| [req-002-registry-trigger-and-reason.md](requirements/req-002-registry-trigger-and-reason.md) | Each manifest has a trigger or a stated reason |
| [req-003-graph-trigger-and-pass.md](requirements/req-003-graph-trigger-and-pass.md) | The dependency graph has triggers and matches the code |
| [req-004-paragraph-limit.md](requirements/req-004-paragraph-limit.md) | The docs check enforces a paragraph word limit |
| [req-005-history-words.md](requirements/req-005-history-words.md) | The docs check flags history words |
| [req-006-overview-rewrite.md](requirements/req-006-overview-rewrite.md) | The architecture overview reads as the current state |
| [req-007-delivery-docs-check.md](requirements/req-007-delivery-docs-check.md) | I-E Delivery runs the docs check |
| [req-008-archive-commit-check.md](requirements/req-008-archive-commit-check.md) | Ship checks that the archive commit holds the archive |
| [req-009-literal-add-paths.md](requirements/req-009-literal-add-paths.md) | Commit guidance names literal paths for git add |
| [req-010-docs-unit-red.md](requirements/req-010-docs-unit-red.md) | A docs unit logs RED only after a check fails |
| [req-011-write-edit-outside-worktree.md](requirements/req-011-write-edit-outside-worktree.md) | gate-write refuses a Write or Edit outside the worktree |
| [req-012-shell-redirects.md](requirements/req-012-shell-redirects.md) | gate-write refuses a shell redirect outside the worktree |
| [req-013-case-brace-heredoc.md](requirements/req-013-case-brace-heredoc.md) | gate-write refuses a case, brace group, or heredoc write |
| [req-014-tee-sed-append.md](requirements/req-014-tee-sed-append.md) | gate-write refuses tee, sed -i, and append forms |
| [req-015-allowed-targets.md](requirements/req-015-allowed-targets.md) | A step still writes inside its worktree and scratch folders |
| [req-016-non-step-unchanged.md](requirements/req-016-non-step-unchanged.md) | gate-write changes nothing outside a step session |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | Each new suite runs fast. | Under 20 seconds | Suite timing |
| NFR-002 | Security | The `gate-write` change widens nothing. | No input moves from exit 2 to exit 0 | The REQ-016 AC-2 suite |

## API Summary

None. The feature has no endpoint.

## Data Model Summary

None. The feature adds no stored entity.

## Write routes

The `gate-write` rule (ADR-0398) covers each route that the hook reads. The step decision row for 0000839 requires this list.

| Route | Read by the hook today | Covered by the new rule | Requirement |
|-------|------------------------|-------------------------|-------------|
| Write tool, `file_path` | yes | yes | REQ-011 |
| Edit tool, `file_path` or `path` | yes | yes | REQ-011 |
| Redirect `>` | yes | yes | REQ-012 |
| Redirect `>>`, `>\|`, `&>`, `&>>` | yes | yes | REQ-014 |
| Redirect after a subshell `)` | yes | yes | REQ-012 |
| Redirect after `cd` | yes | yes | REQ-012 |
| Redirect in a `case` arm | yes | yes | REQ-013 |
| Redirect on a brace group | yes | yes | REQ-013 |
| Heredoc `cat > path <<EOF` | yes | yes | REQ-013 |
| `tee` argument | yes | yes | REQ-014 |
| `sed -i` file argument | yes | yes | REQ-014 |
| A `..` path or a symlink out of the worktree | yes, by real path | yes | REQ-011 |
| `cp`, `mv`, `dd`, `install`, `ln` | no | no, an existing limit | Out of scope |
| A script or program that writes | no | no, an existing limit | Out of scope |
| A target built from a variable or `$(...)` | no | no, an existing limit | REQ-016 AC-3 |

## Component Interactions

```mermaid
flowchart LR
    MQ[merge-queue.mjs] -->|setVersions| VF[version-files.mjs]
    VF -->|writes| AB[docs/about.md]
    SH[ship and delivery] -->|check, ship| DC[docs-check.mjs]
    DC -->|reads| DR[docs-rules.mjs]
    DC -->|reads| MF[docs/manifest]
    ST[step session] -->|tool call| GW[gate-write.mjs]
```

## Test impact

The scan covers the causes that this run triggers. Each cause names the greps that found its tests.

| Cause | Test | Unit |
|-------|------|------|
| Backlog entry ids 0000843, 0000806, 0000829, 0000830, 0000831, 0000832, 0000833, 0000834, 0000839 | none found | u-living-docs |
| Pack file edit (hook, scripts, skills, standards) | `test-0000493-req-004-handoff-text.sh` | each unit that edits a pack file |
| Hook change (`gate-write`, `block-forced-add`) | `test-0000164-req-001-gate-write-outside-project.sh`, `test-0000164-req-002-gate-write-documented-scope.sh`, `test-0000164-req-006-gate-write-symlink-cases.sh`, `test-0000164-req-007-gate-write-doc-correction.sh`, `test-0000393-req-001-gate-write-shell.sh`, `test-0000643-req-005-gate-write-subshell.mjs`, `test-0000245-req-001-hook-enforcement-reference.sh`, `test-0000035-req-001-hook-parity.sh`, `test-0000317-req-002-block-forced-add.sh`, `test-0000357-req-002-wider-forced-add-guard.sh`, `test-0000393-req-002-forced-add-options.sh`, `test-0000636-req-001-literal-add-paths.sh` | u-gate-write, u-ship-guards |
| Guard widening rule | `test-0000252-req-001-guard-widening-rule.sh`, `test-0000009-rail-tightening.sh` | u-gate-write |
| Output order and message text (hook messages) | `test-0000151-req-003-hook-stderr-reasons.sh` | u-gate-write, u-ship-guards |
| Version write | `test-0000378-req-001-version-files.sh`, `test-0000378-req-002-003-merge-queue.sh`, `test-0000393-req-003-pack-version-record.sh` | u-about-fields |
| Docs rules and manifests | `test-0000644-req-005-consumer-install.sh`, `test-0000644-req-006-skill-rules.sh`, `test-0000644-req-007-existing-docs-pass.sh`, `test-0000616-req-001-002-living-docs.sh` | u-doc-rules, u-manifests |
| Overview edit | `test-0000204-req-003-living-docs.sh`, `test-0000205-req-005-living-docs-and-counts.sh`, `test-0000456-req-001-shared-files.sh`, `test-0000641-req-007-docs.sh`, `test-0000643-req-006-docs.sh`, `test-0000644-req-007-existing-docs-pass.sh`, `test-0000042-req-008-pack-prose.sh` | u-living-docs |
| Roadmap standards edit (I-E Delivery) | `test-0000043-req-008-roadmap-delivery.sh`, `test-0000319-req-003-delivery-check.sh`, `test-0000205-req-004-initiative-skill.sh`, `test-0000205-req-007-stage-ownership.sh`, `test-0000189-req-004-initiative-states.sh` | u-delivery |
| Ship skill edit (Step 4) | `test-0000519-req-001-ship-removal-command.sh`, `test-0000636-req-001-literal-add-paths.sh`, `test-0000747-req-001-002-ship-and-live-run-text.sh`, `test-0000025-req-002-ship-agent-p7-git-add.sh`, `test-0000327-req-003-ship-skill-rules.sh`, `test-0000384-skill-text.sh` | u-ship-guards |
| Skill-text budget and size cap (ship, implement, initiative) | the line-cap suites that match each `SKILL.md` | u-ship-guards, u-docs-red, u-delivery |
| Build log check edit | `test-0000580-req-003-check-docs-unit.sh`, `test-0000358-req-002-003-build-log-checks.sh`, `test-0000617-req-001-batched-markers.sh`, `test-0000617-req-002-backdated-red.sh`, `test-0000746-req-001-check-13-range.sh` | u-docs-red |
| Rule edit (anchored rules in edited text) | `assert_rule` suites that name each edited anchor | each unit that edits a skill or standard |
| New test file | `test-0000164-req-008` style tests, `run-tests.sh`, `run-tests.ps1`, and the copy under `src/ravintio-zero/tests/` | each unit that adds a suite |
| Anchor edit | byte-cap and `assert_` ratchet suites that name each edited file | each unit that adds an anchor |

## Branch-point reads

The reads come from `origin/initiative/0000733-high-and-medium-backlog` after `git fetch origin` on 2026-12-09.

| File | Commit read | Unit |
|------|-------------|------|
| `src/ravintio-zero/hooks/enforcement/gate-write.mjs` | 85db5455 | u-gate-write |
| `src/ravintio-zero/standards/hook-enforcement.md` | 59aa8f4f | u-gate-write |
| `src/ravintio-zero/hooks/enforcement/docs-rules.mjs` | 85db5455 | u-doc-rules |
| `src/ravintio-zero/scripts/docs-check.mjs` | 657d3d10 | u-doc-rules |
| `docs/manifest/manifest.schema.json` | 85db5455 | u-doc-rules |
| `docs/manifest/README.md` | dc8b9c54 | u-doc-rules |
| `src/ravintio-zero/scripts/version-files.mjs` | a1d31cee | u-about-fields |
| `src/ravintio-zero/scripts/merge-queue.mjs` | 392e5438 | u-about-fields |
| `docs/about.md` | a3002bb8 | u-about-fields |
| `src/ravintio-zero/hooks/enforcement/block-forced-add.mjs` | c269f565 | u-ship-guards |
| `src/ravintio-zero/standards/commit-standards.md` | bba6bd0f | u-ship-guards |
| `src/ravintio-zero/skills/ravintio-ship/SKILL.md` | a3002bb8 | u-ship-guards |
| `src/ravintio-zero/scripts/archive-check.mjs` | new | u-ship-guards |
| `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | 1026a6dd | u-docs-red |
| `src/ravintio-zero/scripts/build-log-check.mjs` | 35317d3e | u-docs-red |
| `src/ravintio-zero/standards/roadmap-standards.md` | a3002bb8 | u-delivery |
| `src/ravintio-zero/skills/ravintio-initiative/SKILL.md` | a3002bb8 | u-delivery |
| `docs/manifest/about.md.yml` | 85db5455 | u-manifests |
| `docs/manifest/adr.yml` | 85db5455 | u-manifests |
| `docs/manifest/component-registry.md.yml` | 85db5455 | u-manifests |
| `docs/manifest/dependency-graph.md.yml` | 85db5455 | u-manifests |
| `docs/dependency-graph.md` | e200633a | u-manifests |
| `docs/manifest/architecture-overview.md.yml` | 85db5455 | u-living-docs |
| `docs/architecture-overview.md` | a3002bb8 | u-living-docs |
| `docs/about.md` | a3002bb8 | u-living-docs |

## Concurrency plan

Units in one batch run at the same time. Each unit mirrors its pack edits from `src/ravintio-zero/` to `ravintio-zero/`.

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| u-gate-write | none | `src/ravintio-zero/hooks/enforcement/gate-write.mjs`, `src/ravintio-zero/standards/hook-enforcement.md`, `ravintio-zero/hooks/enforcement/gate-write.mjs`, `ravintio-zero/standards/hook-enforcement.md`, and `ravintio-zero/tests/test-0000842-req-011-016-gate-write-worktree.sh` and `src/ravintio-zero/tests/test-0000842-req-011-016-gate-write-worktree.sh` | 1 | none | none |
| u-doc-rules | none | `src/ravintio-zero/hooks/enforcement/docs-rules.mjs`, `src/ravintio-zero/scripts/docs-check.mjs`, `docs/manifest/manifest.schema.json`, `docs/manifest/README.md`, `ravintio-zero/hooks/enforcement/docs-rules.mjs`, `ravintio-zero/scripts/docs-check.mjs`, and `ravintio-zero/tests/test-0000842-req-002-004-005-docs-rules.sh` and `src/ravintio-zero/tests/test-0000842-req-002-004-005-docs-rules.sh` | 1 | none | none |
| u-about-fields | none | `src/ravintio-zero/scripts/version-files.mjs`, `src/ravintio-zero/scripts/merge-queue.mjs`, `ravintio-zero/scripts/version-files.mjs`, `ravintio-zero/scripts/merge-queue.mjs`, and `ravintio-zero/tests/test-0000842-req-001-about-fields.sh` and `src/ravintio-zero/tests/test-0000842-req-001-about-fields.sh` | 1 | none | none |
| u-ship-guards | none | `src/ravintio-zero/scripts/archive-check.mjs`, `src/ravintio-zero/skills/ravintio-ship/SKILL.md`, `src/ravintio-zero/standards/commit-standards.md`, `src/ravintio-zero/hooks/enforcement/block-forced-add.mjs`, `ravintio-zero/scripts/archive-check.mjs`, `ravintio-zero/skills/ravintio-ship/SKILL.md`, `ravintio-zero/standards/commit-standards.md`, `ravintio-zero/hooks/enforcement/block-forced-add.mjs`, and `ravintio-zero/tests/test-0000842-req-008-009-ship-guards.sh` and `src/ravintio-zero/tests/test-0000842-req-008-009-ship-guards.sh` | 1 | none | none |
| u-docs-red | none | `src/ravintio-zero/skills/ravintio-implement/SKILL.md`, `src/ravintio-zero/scripts/build-log-check.mjs`, `ravintio-zero/skills/ravintio-implement/SKILL.md`, `ravintio-zero/scripts/build-log-check.mjs`, and `ravintio-zero/tests/test-0000842-req-010-docs-unit-red.sh` and `src/ravintio-zero/tests/test-0000842-req-010-docs-unit-red.sh` | 1 | none | none |
| u-delivery | none | `src/ravintio-zero/standards/roadmap-standards.md`, `src/ravintio-zero/skills/ravintio-initiative/SKILL.md`, `ravintio-zero/standards/roadmap-standards.md`, `ravintio-zero/skills/ravintio-initiative/SKILL.md`, and `ravintio-zero/tests/test-0000842-req-007-delivery-docs-check.sh` and `src/ravintio-zero/tests/test-0000842-req-007-delivery-docs-check.sh` | 1 | none | none |
| u-manifests | u-doc-rules | `docs/manifest/about.md.yml`, `docs/manifest/adr.yml`, `docs/manifest/component-registry.md.yml`, `docs/manifest/dependency-graph.md.yml`, `docs/dependency-graph.md`, and `ravintio-zero/tests/test-0000842-req-002-003-manifests.sh` and `src/ravintio-zero/tests/test-0000842-req-002-003-manifests.sh` | 2 | The manifests need the `no_trigger_reason` parser from u-doc-rules. | none |
| u-living-docs | u-gate-write, u-doc-rules, u-about-fields, u-ship-guards, u-docs-red, u-delivery, u-manifests | `docs/architecture-overview.md`, `docs/manifest/architecture-overview.md.yml`, `docs/about.md`, `docs/component-registry.md` if the pass finds a difference, and `ravintio-zero/tests/test-0000842-req-006-overview.sh` and `src/ravintio-zero/tests/test-0000842-req-006-overview.sh` | 3 | The overview describes each rule that the earlier units add. | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A step session carries `RAVINTIO_INITIATIVE_STEP=1` in the hook's environment. | The rule never applies. |
| A-002 | The hook's `cwd` is the worktree root. | The rule treats a subfolder as the worktree. |

## Open Questions

None.
