# Execution Plan - Governed living docs

**Feature:** 0000644-governed-living-docs
**Version:** 0.188.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001](requirements/req-001-manifests-and-structure.md) | Manifests and structure check |
| [req-002](requirements/req-002-history-and-sentence-rules.md) | History and sentence rules |
| [req-003](requirements/req-003-write-hook.md) | Write hook |
| [req-004](requirements/req-004-ship-checks.md) | Ship checks |
| [req-005](requirements/req-005-consumer-install.md) | Consumer install |
| [req-006](requirements/req-006-skill-rules.md) | Skill and template rules |
| [req-007](requirements/req-007-existing-docs-pass.md) | Existing docs pass |
| [req-008](requirements/req-008-latest-release-rule.md) | Latest stable release rule |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Performance | The check is fast on this repo | under 10 seconds | time the command |
| NFR-002 | Security | The `gate-write` rule only adds blocks | every existing `gate-write` suite passes | test run |

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| New test file | one `test-0000644-req-*.sh` for each unit, in both test trees | all |
| Hook change | every suite that names `gate-write`, led by `test-0000393-req-001-gate-write-shell.sh` and `test-0000028-req-002-shared-module-extraction.sh` | U3 |
| Workflow job or step edit | `test-0000355-req-003-workflow-marker.sh`, `test-0000394-req-002-pinned-actions.sh`, `test-0000390-req-003-enforcement-points.sh` | U4 |
| Setup output | `test-0000382-req-005-clear-first-run.sh`, `test-0000382-req-006-pack-facts-file.sh` | U4 |
| Skill-text budget | suites that read the ship, implement, and plan skills, led by `test-0000384-skill-text.sh` | U5 |
| Template edit | `test-0000384-req-002-003-templates.sh` | U5 |
| Fixture-pinned line | none found | U5 |
| Pack file edit | `test-0000493-req-004-handoff-text.sh` | all |
| Pack content | `test-0000042-req-010-pack-wording-allowlist.sh`, `test-0000042-req-008-pack-prose.sh` | U1 |
| Standard edit | `test-0000005-pack-governance.sh`, `test-0000171-req-006-pack-path-check.sh` | U2 |
| Prose rewrite | `test-0000205-req-005-living-docs-and-counts.sh`, `test-0000204-req-003-living-docs.sh`, `test-0000641-req-007-docs.sh`, `test-0000643-req-006-docs.sh`, `test-0000643-req-008-runbook-shells.sh`, `test-0000642-req-004-score-standard.sh`, `test-0000625-req-003-repo-root.sh`, and each other suite that names a file under `docs/` | U6 |
| Diff reader | worlds for add, rename, and delete in `test-0000644-req-004-ship-checks.sh` | U1 |
| Backlog entry id | none found | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/ravintio-zero/hooks/enforcement/docs-rules.mjs | new | U1 |
| src/ravintio-zero/scripts/docs-check.mjs | new | U1 |
| src/ravintio-zero/standards/library-standards/_version-policy.md | c269f565 | U2 |
| src/ravintio-zero/skills/ravintio-plan/SKILL.md | 10b59c0b | U2, U5 |
| src/ravintio-zero/hooks/enforcement/gate-write.mjs | 5b9ba61d | U3 |
| src/ravintio-zero/setup.sh | 395d59c2 | U4 |
| src/ravintio-zero/setup.ps1 | 395d59c2 | U4 |
| src/ravintio-zero/hooks/pre-commit | c269f565 | U4 |
| src/ravintio-zero/hooks/ravintio.yml | c269f565 | U4 |
| .github/workflows/ravintio.yml | c45b1706 | U4 |
| src/ravintio-zero/skills/ravintio-ship/SKILL.md | 41ebe298 | U5 |
| src/ravintio-zero/skills/ravintio-implement/SKILL.md | 7647056e | U5 |
| src/ravintio-zero/templates/about.template.md | c269f565 | U5 |
| docs/architecture-overview.md | 5b9ba61d | U6 |
| docs/decisions-index.md | 5b9ba61d | U6 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | docs-rules.mjs, docs-check.mjs, test-0000644-req-001 | 1 | none | none |
| U2 | none | _version-policy.md, ravintio-plan/SKILL.md, test-0000644-req-008 | 1 | none | none |
| U3 | U1 | gate-write.mjs, test-0000644-req-003 | 2 | none | none |
| U4 | U1 | setup.sh, setup.ps1, pre-commit, ravintio.yml, test-0000644-req-005 | 2 | none | none |
| U5 | U1, U2 | skills, templates, test-0000644-req-006 | 2 | none | none |
| U6 | U1, U5 | docs/, docs/manifest/, pinned tests | 3 | The living docs unit needs the check and the final rules | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A passive voice pattern is close enough | False breaches or misses |

## Open Questions

None.
