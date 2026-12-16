---
title: "Decisions index"
summary: "Lists each decision record in docs/adr/ with its title and status."
---
# Decisions index

This doc lists each decision record in `docs/adr/`. Each record holds its context, decision, and consequences.

## Where ADRs live

Every ADR is a file in `docs/adr/`, named `{NNNN}-{slug}.md`. The map `docs/adr/.migration-map.json` links each old reference to its ADR number. Some early records use the product name and paths of their time.

## All Architecture Decision Records

| ADR | Title | Status |
|-----|-------|--------|
| [ADR-0001](adr/0001-pretooluse-block-mechanism.md) | PreToolUse Block Mechanism — hookSpecificOutput deny vs exit code 2 | accepted |
| [ADR-0002](adr/0002-allowlist-hardcoded-vs-configurable.md) | Bash Allowlist — Hardcoded vs Per-Project Configurable | accepted |
| [ADR-0003](adr/0003-unconditional-vs-pattern-based-blocking.md) | Blocking Strategy — Unconditional (Grep, WebFetch) vs Pattern-Based (Bash) | accepted |
| [ADR-0004](adr/0004-hook-script-ownership-split.md) | Hook Script Ownership — Authored in planifest-framework, Contributed Upstream Later | accepted |
| [ADR-0005](adr/0005-three-tier-enforcement-model.md) | Three-tier enforcement model for multi-tool hook support | accepted |
| [ADR-0006](adr/0006-common-envelope-shape.md) | Common envelope shape for hook script inputs | accepted |
| [ADR-0007](adr/0007-flag-file-deduplication.md) | Temp filesystem flag file for phase_start deduplication | accepted |
| [ADR-0008](adr/0008-two-check-gate-model.md) | Two-check path gate for write enforcement (existence + prefix matching) | accepted |
| [ADR-0009](adr/0009-exit-zero-failure-mode.md) | Exit-0 failure mode for all hook scripts | accepted |
| [ADR-0010](adr/0010-copy-then-delete-archive.md) | Copy-then-delete archive strategy for plan/current/ | accepted |
| [ADR-0011](adr/0011-px-prefix-convention.md) | Px prefix convention for pipeline phase indicators | accepted |
| [ADR-0012](adr/0012-advisory-commit-msg-hook.md) | Blocking commit-msg hook (exit 1 on violation) | superseded |
| [ADR-0013](adr/0013-anthropic-first-skill-trust-model.md) | Anthropic-first skill trust model | accepted |
| [ADR-0014](adr/0014-plan-scoped-skill-lifecycle.md) | Two-tier external skill storage with plan-scoped lifecycle | accepted |
| [ADR-0015](adr/0015-tdd-inner-loop-as-codegen-subloop.md) | TDD inner loop orchestrated within codegen-agent | accepted |
| [ADR-0016](adr/0016-subagent-model-tier-convention.md) | Sub-agent model tier — recommended_model frontmatter convention | accepted |
| [ADR-0017](adr/0017-regression-promotion-criteria.md) | Regression promotion — agent-tag plus human-confirm | accepted |
| [ADR-0018](adr/0018-library-standards-directory-tree.md) | Per-language directory tree for library standards | accepted |
| [ADR-0019](adr/0019-planifest-overrides-sibling-directory.md) | planifest-overrides as repo-root sibling directory | accepted |
| [ADR-0020](adr/0020-sentinel-file-orchestrator-enforcement.md) | Sentinel file for orchestrator enforcement | accepted |
| [ADR-0021](adr/0021-repo-instructions-via-design-md.md) | Repo instructions loaded into design.md at P0 | accepted |
| [ADR-0022](adr/0022-markdown-migration-files.md) | Markdown migration files with interactive migrator skill | accepted |
| [ADR-0023](adr/0023-two-registry-capability-skills.md) | Two-registry model for capability skills | accepted |
| [ADR-0024](adr/0024-build-log-as-markdown.md) | Build log as a plain Markdown working file | accepted |
| [ADR-0025](adr/0025-model-tier-abstraction.md) | Model routing via capability tiers, not model names | accepted |
| [ADR-0026](adr/0026-parallelism-as-skill-instructions.md) | Parallelism enforced via skill instructions, not hooks | accepted |
| [ADR-0027](adr/0027-p8-as-separate-phase.md) | Build Assessment as a separate Phase 8 skill | accepted |
| [ADR-0028](adr/0028-explicit-build-target-field.md) | Explicit Build target field over stack inference | accepted |
| [ADR-0029](adr/0029-telemetry-guidance-centralised.md) | Telemetry guidance centralised in standards file | accepted |
| [ADR-0030](adr/0030-optimise-agent-suggestion-only.md) | Optimise-agent is suggestion-only | accepted |
| [ADR-0031](adr/0031-setup-manifest-for-managed-directories.md) | Setup manifest for managed directory tracking | accepted |
| [ADR-0032](adr/0032-locale-tagged-language-quirks-files.md) | Locale-tagged language quirks files | accepted |
| [ADR-0033](adr/0033-plugin-as-canonical-source-for-routing-rules.md) | Plugin as canonical source for context-mode routing rules | accepted |
| [ADR-0034](adr/0034-no-per-tool-routing-rules-fallback.md) | No per-tool routing rules fallback for non-plugin tools | accepted |
| [ADR-0035](adr/0035-external-skills-opt-in-flag.md) | External skill library is opt-in via --include-full-skill-library flag | accepted |
| [ADR-0036](adr/0036-attribution-txt-per-skill.md) | attribution.txt as a standalone file alongside each external skill | accepted |
| [ADR-0037](adr/0037-auto-trigger-hook-plus-fallback.md) | Auto-trigger orchestrator via UserPromptSubmit hook with CLAUDE.md fallback | accepted |
| [ADR-0038](adr/0038-skill-map-in-design-md.md) | Skill-to-requirement map embedded in design.md | accepted |
| [ADR-0039](adr/0039-gate-write-windows-path-normalisation.md) | gate-write Windows path normalisation via posix-norm before startsWith | accepted |
| [ADR-0040](adr/0040-pause-resume-via-pause-md.md) | Pause and resume via plan/current/pause.md file | accepted |
| [ADR-0041](adr/0041-agent-tool-in-allowedtools.md) | Agent tool added to allowedTools for Claude Code projects | accepted |
| [ADR-0042](adr/0042-skill-name-field-as-canonical-identifier.md) | SKILL.md name field is the canonical skill identifier | accepted |
| [ADR-0043](adr/0043-input-validation-section-conditional.md) | Input validation section in requirement template is conditional, not mandatory | accepted |
| [ADR-0044](adr/0044-hook-deny-response-format.md) | Hook deny response format — translation in the adapter layer | accepted |
| [ADR-0045](adr/0045-workspace-hook-config-write-strategy.md) | Workspace hook config write strategy — Planifest owns the workspace-level file | accepted |
| [ADR-0046](adr/0046-hook-adapter-architecture.md) | Hook adapter architecture — delegating to shared enforcement scripts | accepted |
| [ADR-0047](adr/0047-three-file-documentation-architecture.md) | Three-file documentation architecture | accepted |
| [ADR-0048](adr/0048-formal-p9-ship-phase.md) | Formal P9 Ship phase — pipeline extended to P0–P9 | accepted |
| [ADR-0049](adr/0049-ship-agent-orchestrates-p7-p8-p9.md) | Ship-agent orchestrates P7 Archive, P8 Build Assessment, and P9 Ship | accepted |
| [ADR-0050](adr/0050-p9-human-push-pr-decision-protocol.md) | P9 human push/PR decision protocol | accepted |
| [ADR-0051](adr/0051-run-mode-sentinel-file.md) | Run-mode persisted as sentinel file | accepted |
| [ADR-0052](adr/0052-retroactive-tags-via-migration.md) | Retroactive release tags delivered as a Planifest migration | accepted |
| [ADR-0053](adr/0053-four-adoption-mode-taxonomy.md) | Four Adoption Mode Taxonomy | accepted |
| [ADR-0054](adr/0054-signal-conflict-priority-order.md) | Signal Conflict Priority Order | accepted |
| [ADR-0055](adr/0055-docs-about-md-as-version-source.md) | docs/about.md as Canonical Version Source | accepted |
| [ADR-0056](adr/0056-version-bump-rules-by-track.md) | Version Bump Rules by Pipeline Track | accepted |
| [ADR-0057](adr/0057-version-regression-hard-block.md) | Version Regression Hard Block | accepted |
| [ADR-0058](adr/0058-resumable-migration.md) | Resumable Migration with Progress File | accepted |
| [ADR-0059](adr/0059-derived-scope-lock-scenarios.md) | Derived Scope Lock Scenarios over Fixed Checklist | accepted |
| [ADR-0060](adr/0060-one-question-at-a-time.md) | One-Question-at-a-Time as Framework-Wide Instruction | accepted |
| [ADR-0061](adr/0061-incremental-p0-audit-trail.md) | Incremental P0 Audit Trail Writes | accepted |
| [ADR-0062](adr/0062-docs-lifecycle-ownership.md) | docs/ Lifecycle Ownership | accepted |
| [ADR-0063](adr/0063-interrupted-p9-detection-signal.md) | Interrupted P9 Detection Signal | accepted |
| [ADR-0064](adr/0064-new-session-recommendation-not-block.md) | New Session Recommendation Not Block | accepted |
| [ADR-0065](adr/0065-stale-run-mode-warn-and-clear.md) | Stale Run-Mode Warn-and-Clear at P0 | accepted |
| [ADR-0066](adr/0066-run-mode-deletion-at-p9.md) | Run-Mode Deletion Owned by P9 | accepted |
| [ADR-0067](adr/0067-backlog-folder-not-editable-lifecycle.md) | Backlog Folder Instead of Editable Post-Archive Lifecycle | accepted |
| [ADR-0068](adr/0068-product-yml-version-policy.md) | product.yml with versionPolicy for Product-Level Versioning | accepted |
| [ADR-0069](adr/0069-loop-toggles-in-planifest-overrides.md) | Per-Loop Toggles Live in planifest-overrides/loop-toggles.yml | accepted |
| [ADR-0070](adr/0070-ratchet-approval-marker-file.md) | Single-Use Marker File for Human-Approved Weakening | accepted |
| [ADR-0071](adr/0071-cascade-threshold-three-artifacts.md) | Invalidation Cascades Larger Than 3 Artifacts Require Human Approval | accepted |
| [ADR-0072](adr/0072-maker-checker-fresh-context.md) | Verifiers Run as Fresh-Context Subagents with REJECT Default | accepted |
| [ADR-0073](adr/0073-deterministic-caps-budget-enforcement.md) | Caps, Budgets, and the Ratchet Run Deterministically | accepted |
| [ADR-0074](adr/0074-cross-model-gate-pre-p7.md) | Cross-Model Review Gate Sits at End of P6, Strictly Before P7 Archive | accepted |
| [ADR-0075](adr/0075-ratchet-approve-agent-write-on-instruction.md) | Ratchet-Approve: Agent Write on Explicit Instruction | accepted |
| [ADR-0076](adr/0076-cross-platform-hook-runtime-unification.md) | Cross-Platform Hook Runtime Unification (.sh → .mjs) | accepted |
| [ADR-0077](adr/0077-scope-lock-suggested-answers-on-demand-subagent.md) | Scope Lock Suggested Answers via On-Demand Subagent | accepted |
| [ADR-0078](adr/0078-structured-p0-discovery-pass-and-discovery-md-lifecycle.md) | Structured P0 Discovery Pass and discovery.md Lifecycle | accepted |
| [ADR-0079](adr/0079-unify-telemetry-gating-remove-context-mode-mcp-coupling.md) | Unify Telemetry Gating by Removing the --context-mode-mcp Coupling | accepted |
| [ADR-0080](adr/0080-telemetry-failure-detection-and-interactive-recovery.md) | Telemetry Failure Detection and Interactive Recovery | accepted |
| [ADR-0081](adr/0081-discovery-md-elevated-to-hard-limit-status.md) | discovery.md Elevated to Hard Limit Status | accepted |
| [ADR-0082](adr/0082-self-description-check-as-separate-script.md) | Repository self-description CI check is a separate script, not an extension of consistency-check.mjs | accepted |
| [ADR-0083](adr/0083-context-pressure-phase-mapping.md) | context_pressure telemetry events map to phase: \\"orchestrator\\" | accepted |
| [ADR-0084](adr/0084-hardcoded-deletion-allowlist.md) | Hardcoded, non-extensible deletion allowlist | accepted |
| [ADR-0085](adr/0085-single-marker-file-dual-purpose.md) | Single marker file serves as both install-time record and refresh retry cache | accepted |
| [ADR-0086](adr/0086-mandatory-confirmation-gate.md) | Mandatory human confirmation gate regardless of reconstruction confidence | accepted |
| [ADR-0087](adr/0087-explicit-tool-selection.md) | Tool selection is explicit input, never silently auto-resolved | accepted |
| [ADR-0088](adr/0088-no-automatic-retry.md) | No automatic retry on setup failure | accepted |
| [ADR-0089](adr/0089-opus5-model-tier-override-for-audit.md) | claude-opus-5 model-tier override for the content audit subagent | accepted |
| [ADR-0090](adr/0090-guardrailed-baseline-gated-trim-process.md) | Guardrailed, baseline-gated trim process for skill/instruction content | accepted |
| [ADR-0091](adr/0091-agent-dispatch-standards-file.md) | Extract agent dispatch reference data into a standards file | accepted |
| [ADR-0092](adr/0092-dual-detector-content-loss-verification.md) | Dual-Detector Content-Loss Verification | accepted |
| [ADR-0093](adr/0093-restore-continuous-run-p1-p3.md) | Restore continuous_run exception for P1-P3 gates | accepted |
| [ADR-0094](adr/0094-product-yml-for-single-component-projects.md) | product.yml Extended to Single-Component Projects as Declared Product ID Home | accepted |
| [ADR-0095](adr/0095-ship-agent-pr-footer-default-off.md) | Ship-agent PR footer default-off, opt-in via repo instruction | accepted |
| [ADR-0096](adr/0096-setup-config-overrides-precedence.md) | Setup config overrides precedence | proposed |
| [ADR-0097](adr/0097-scope-lock-default-drafted-batch-presented.md) | Scope Lock Default-Drafted, Batch-Presented Answers | accepted |
| [ADR-0098](adr/0098-product-yml-live-component-versions.md) | product.yml components[] as Path Pointers, Not Cached Versions | accepted |
| [ADR-0099](adr/0099-telemetry-emit-event-receipt-backstop.md) | Telemetry emit_event receipt backstop | accepted |
| [ADR-0100](adr/0100-framework-update-policy-p0-step.md) | Framework Update Policy as a new P0 step, not a migrator extension | accepted |
| [ADR-0101](adr/0101-skill-scope-principle.md) | Skill-scope principle — does this skill earn its place | accepted |
| [ADR-0102](adr/0102-minimal-phase-1-artifact-set.md) | Minimal default Phase 1 artifact set | accepted |
| [ADR-0103](adr/0103-network-level-retry-semantics.md) | Network-level retry semantics for telemetry emission | proposed |
| [ADR-0104](adr/0104-shared-module-placement-and-install-topology.md) | Shared module placement and install topology | proposed |
| [ADR-0105](adr/0105-em-dash-guard-attachment-point-and-bypass.md) | Em dash guard attachment point and bypass | proposed |
| [ADR-0106](adr/0106-self-modification-sequencing.md) | Self-modification sequencing for hook extraction and reinstall | proposed |
| [ADR-0107](adr/0107-claude-code-only-target.md) | Claude Code is the only supported tool target | accepted |
| [ADR-0108](adr/0108-five-phase-contract.md) | Five-phase pipeline contract and skill consolidation | accepted |
| [ADR-0109](adr/0109-rename-and-product-identity.md) | Folder rename and product identity | accepted |
| [ADR-0110](adr/0110-single-route.md) | One route: the feature pipeline | accepted |
| [ADR-0111](adr/0111-present-state-docs.md) | Living docs describe the present only | accepted |
| [ADR-0112](adr/0112-setup-config-record-lives-in-plan-state.md) | The setup-config record lives in plan/state/ | accepted |
| [ADR-0113](adr/0113-refresh-setup-source-precedence.md) | Refresh-setup reads the record before the marker | accepted |
| [ADR-0114](adr/0114-inline-cleanup-of-the-old-record.md) | Setup removes the old record inline | accepted |
| [ADR-0115](adr/0115-telemetry-is-not-a-framework-concern.md) | Telemetry is not a framework concern | accepted |
| [ADR-0116](adr/0116-setup-cleans-up-telemetry-wiring.md) | Setup cleans up telemetry wiring on every run | accepted |
| [ADR-0117](adr/0117-the-phase-vocabulary-lives-in-prose.md) | The phase vocabulary lives in prose, not in a module | accepted |
| [ADR-0118](adr/0118-retired-flags-warn-and-continue.md) | Retired setup flags warn and continue | accepted |
| [ADR-0119](adr/0119-atomic-settings-json-writes.md) | settings.json writes go through a temporary file and a rename | accepted |
| [ADR-0120](adr/0120-stack-unchanged.md) | The stack stays as it is | accepted |
| [ADR-0121](adr/0121-ps1-hook-entries-match-setup-sh.md) | setup.ps1 writes the same hook entries as setup.sh | accepted |
| [ADR-0122](adr/0122-ps1-supports-powershell-5-1.md) | setup.ps1 supports Windows PowerShell 5.1 | accepted |
| [ADR-0123](adr/0123-ps1-flags-are-case-sensitive.md) | setup.ps1 flags are case-sensitive | accepted |
| [ADR-0124](adr/0124-stray-test-files-fail-the-run.md) | Stray test files fail the run | accepted |
| [ADR-0125](adr/0125-powershell-suites-without-pester.md) | PowerShell suites use a plain assert helper | accepted |
| [ADR-0126](adr/0126-ci-runs-powershell-suites-on-windows.md) | CI runs the PowerShell suites on Windows under both hosts | superseded |
| [ADR-0127](adr/0127-repo-self-hosts-on-planifest-zero.md) | The repo self-hosts on planifest-zero | accepted |
| [ADR-0128](adr/0128-bash-suites-run-in-ci-on-ubuntu.md) | The Bash suites run in CI on Ubuntu | accepted |
| [ADR-0129](adr/0129-setup-repairs-hook-entries-it-owns.md) | Setup repairs the hook entries it owns | accepted |
| [ADR-0130](adr/0130-p0-states-standard-iterative-mode.md) | P0 states standard-iterative mode without asking | accepted |
| [ADR-0131](adr/0131-stack-unchanged.md) | The stack stays as it is | accepted |
| [ADR-0132](adr/0132-per-command-hook-filter.md) | Setup filters hook entries one command at a time | accepted |
| [ADR-0133](adr/0133-stack-unchanged.md) | The stack stays as it is | accepted |
| [ADR-0134](adr/0134-invalid-json-exits-1.md) | Invalid JSON exits 1 with a fixed message | accepted |
| [ADR-0135](adr/0135-single-object-hooks-as-array.md) | A single-object hooks value counts as a one-item array | accepted |
| [ADR-0136](adr/0136-release-size-in-product-yml.md) | The release budget lives in product.yml | accepted |
| [ADR-0137](adr/0137-stack-unchanged.md) | The stack stays as it is | accepted |
| [ADR-0138](adr/0138-non-object-settings-exit-1.md) | Valid JSON that is not a settings object exits 1 | accepted |
| [ADR-0139](adr/0139-case-duplicate-keys-ps1-only.md) | Only setup.ps1 rejects case-duplicate keys | accepted |
| [ADR-0140](adr/0140-json-depth-cap-1024.md) | Test-JsonText caps depth at 1024 and runs in linear time | accepted |
| [ADR-0141](adr/0141-park-on-feature-branch.md) | Park keeps the work on the feature branch | accepted |
| [ADR-0142](adr/0142-stack-unchanged.md) | The stack stays as it is | accepted |
| [ADR-0143](adr/0143-cleanup-skips-unreadable-settings.md) | Telemetry cleanup skips an unreadable settings.json | accepted |
| [ADR-0144](adr/0144-non-array-warning-drops-old-value.md) | The non-array warning drops the old value | accepted |
| [ADR-0145](adr/0145-stack-unchanged.md) | The stack stays as it is | accepted |
| [ADR-0146](adr/0146-gated-and-autonomous-run-modes.md) | Gated and autonomous run modes | accepted |
| [ADR-0147](adr/0147-phase-numbers-p0-to-p4-and-prefixes.md) | Phase numbers P0 to P4 and number-plus-name prefixes | accepted |
| [ADR-0148](adr/0148-framework-wording-and-identifier-map.md) | Framework wording and identifier map | accepted |
| [ADR-0149](adr/0149-stack-unchanged.md) | The stack stays as declared | accepted |
| [ADR-0150](adr/0150-roadmap-storage-and-lifecycle.md) | Roadmap storage and lifecycle | accepted |
| [ADR-0151](adr/0151-agent-squash-merge-into-roadmap-branches.md) | Agent squash-merge into roadmap branches | accepted |
| [ADR-0152](adr/0152-driver-script-fresh-session-per-step.md) | Driver script runs each step in a fresh session | accepted |
| [ADR-0153](adr/0153-tag-after-squash-merge.md) | Tag after the squash merge in a roadmap step | accepted |
| [ADR-0154](adr/0154-self-confirmed-roadmap-steps-and-stage-prefixes.md) | Self-confirmed roadmap steps and stage prefixes | accepted |
| [ADR-0155](adr/0155-progress-markers-and-interrupted-unit-resume.md) | Progress markers and interrupted-unit resume | accepted |
| [ADR-0156](adr/0156-stack-unchanged.md) | The stack stays as declared | accepted |
| [ADR-0157](adr/0157-hook-block-reasons-dual-write.md) | Hook block reasons go to stderr and stdout | accepted |
| [ADR-0158](adr/0158-ship-clears-sentinels-before-pr.md) | Ship clears sentinels before the PR | accepted |
| [ADR-0159](adr/0159-dependency-exception-stop.md) | A sixth exception stop for unapproved dependencies | accepted |
| [ADR-0160](adr/0160-roadmap-driver-child-contract.md) | Roadmap driver child contract | accepted |
| [ADR-0161](adr/0161-orchestrator-references-split.md) | Orchestrator references split | accepted |
| [ADR-0162](adr/0162-prune-retired-hooks-by-list.md) | Setup prunes retired hooks by list | accepted |
| [ADR-0163](adr/0163-park-refuses-symlinked-entry-paths.md) | Park refuses symlinked entry paths | accepted |
| [ADR-0164](adr/0164-ravintio-rename-map.md) | RAVINTIO rename map | accepted |
| [ADR-0165](adr/0165-legacy-aliases-in-1x.md) | Legacy aliases stay through 1.x | accepted |
| [ADR-0166](adr/0166-consumer-migration.md) | Consumer migration 0004 | accepted |
| [ADR-0167](adr/0167-brand-guard-test.md) | Brand guard test | accepted |
| [ADR-0168](adr/0168-stack-unchanged.md) | Stack unchanged | accepted |
| [ADR-0169](adr/0169-gate-write-scopes-to-the-project-by-real-path.md) | gate-write scopes to the project by real path | accepted |
| [ADR-0170](adr/0170-retire-telemetry-cleanup-keep-retired-hooks-list.md) | Retire the telemetry cleanup and keep the retired-hooks list | accepted |
| [ADR-0171](adr/0171-file-backlog-skill-never-touches-target-git.md) | The file-backlog skill never touches the target repo's git state | accepted |
| [ADR-0172](adr/0172-relabel-rename-release-as-0-12-0.md) | Relabel the rename release as 0.12.0 | accepted |
| [ADR-0173](adr/0173-stack-unchanged.md) | The stack stays as declared | accepted |
| [ADR-0174](adr/0174-ci-tags-the-merge-commit-on-main.md) | CI tags the merge commit on main | accepted |
| [ADR-0175](adr/0175-one-attribution-check-for-ship-and-ci.md) | One attribution check serves ship and CI | accepted |
| [ADR-0176](adr/0176-setup-turns-off-host-attribution.md) | Setup turns off host attribution when unset | accepted |
| [ADR-0177](adr/0177-stack-unchanged.md) | The stack stays as declared | accepted |
| [ADR-0178](adr/0178-p1-owns-the-story-map.md) | P1 owns the story mapping pass | accepted |
| [ADR-0179](adr/0179-criterion-stays-one-checkbox.md) | A criterion stays one checkbox line with Gherkin steps under it | accepted |
| [ADR-0180](adr/0180-ratchet-guards-step-lines.md) | The ratchet guards Gherkin step lines | accepted |
| [ADR-0181](adr/0181-stack-unchanged.md) | The stack stays as declared | accepted |
| [ADR-0182](adr/0182-system-io-copy.md) | setup.ps1 copies files with System.IO calls | accepted |
| [ADR-0183](adr/0183-timing-total-file.md) | Suites report setup time through a file the runner names | accepted |
| [ADR-0184](adr/0184-no-skill-bundling.md) | skills read one central copy of each pack file | accepted |
| [ADR-0185](adr/0185-stack-unchanged.md) | The stack stays as declared | accepted |
| [ADR-0186](adr/0186-run-speed-sentinel.md) | The run speed lives in its own sentinel file | accepted |
| [ADR-0187](adr/0187-fast-batch-per-phase.md) | Each phase skill lists its own fast batch | accepted |
| [ADR-0188](adr/0188-stack-unchanged.md) | The stack stays as declared | accepted |
| [ADR-0189](adr/0189-marker-lines-as-metric-source.md) | Fixed marker lines are the only metric source | accepted |
| [ADR-0190](adr/0190-report-only-thresholds-in-a-standard.md) | Thresholds live in a pack standard, and the gate only reports | accepted |
| [ADR-0191](adr/0191-rewrite-the-existing-section.md) | Rewrite the existing strict mode section | accepted |
| [ADR-0192](adr/0192-stack-choice.md) | Stack choice | accepted |
| [ADR-0193](adr/0193-clean-break-with-migration.md) | Clean break with a migration | accepted |
| [ADR-0194](adr/0194-move-on-activation.md) | Move the initiative on activation | accepted |
| [ADR-0195](adr/0195-short-initiative-names.md) | Short initiative names | accepted |
| [ADR-0196](adr/0196-old-name-guard-allowlist.md) | Old-name guard with a file allowlist | accepted |
| [ADR-0197](adr/0197-stack-choice.md) | Stack choice | accepted |
| [ADR-0198](adr/0198-read-both-archive-forms.md) | Read both archive folder forms | accepted |
| [ADR-0199](adr/0199-stack-choice.md) | Stack choice | accepted |
| [ADR-0200](adr/0200-retired-flags-fail.md) | Retired flags fail setup | accepted |
| [ADR-0201](adr/0201-stack-choice.md) | Stack choice | accepted |
| [ADR-0202](adr/0202-stack-choice.md) | Stack choice | accepted |
| [ADR-0203](adr/0203-cap-helper-per-program.md) | A cap helper in each program | accepted |
| [ADR-0204](adr/0204-stack-choice.md) | Stack choice | accepted |
| [ADR-0205](adr/0205-counter-file-over-ref-scan.md) | A counter file in place of a scan of every ref | accepted |
| [ADR-0206](adr/0206-stack-choice.md) | Stack choice | accepted |
| [ADR-0207](adr/0207-warn-only-stop-hook.md) | A warn-only Stop hook | accepted |
| [ADR-0208](adr/0208-stack-choice.md) | Stack choice | accepted |
| [ADR-0209](adr/0209-concurrency-table-in-execution-plan.md) | The concurrency table lives in the execution plan | accepted |
| [ADR-0210](adr/0210-stack-choice.md) | Stack choice | accepted |
| [ADR-0211](adr/0211-reviewer-and-refactor-split.md) | A fresh reviewer proposes and the refactor skill applies | accepted |
| [ADR-0212](adr/0212-stack-choice.md) | Stack choice | accepted |
| [ADR-0213](adr/0213-record-location.md) | Postmortem records live in plan/postmortems | accepted |
| [ADR-0214](adr/0214-stack-choice.md) | Stack choice | accepted |
| [ADR-0215](adr/0215-one-skill-two-modes.md) | One retrospective skill with two modes, records in plan/retrospectives | accepted |
| [ADR-0216](adr/0216-stack-choice.md) | Stack choice | accepted |
| [ADR-0217](adr/0217-position-from-branch-ref.md) | Read position from the initiative branch ref | accepted |
| [ADR-0218](adr/0218-stack-choice.md) | Stack choice | accepted |
| [ADR-0219](adr/0219-tables-in-initiative-md.md) | Keep the decision tables in initiative.md | accepted |
| [ADR-0220](adr/0220-stack-choice.md) | Stack choice | accepted |
| [ADR-0221](adr/0221-codex-hook-mapping.md) | Wire only hooks with a confirmed Codex contract | accepted |
| [ADR-0222](adr/0222-record-undefined-asserts-in-a-file.md) | scan the suite for undefined asserts | accepted |
| [ADR-0223](adr/0223-read-the-stream-in-the-watcher.md) | Read the stream in the watcher | accepted |
| [ADR-0224](adr/0224-track-commits-by-ancestry.md) | Track commits by ancestry and stale by key | accepted |
| [ADR-0225](adr/0225-measure-claude-md-without-overrides.md) | Measure CLAUDE.md without the override block | accepted |
| [ADR-0226](adr/0226-resume-signals-by-script.md) | Report resume signals with a script run by the session start hook | accepted |
| [ADR-0227](adr/0227-split-by-moment-of-use.md) | Split the orchestrator skill by moment of use | accepted |
| [ADR-0228](adr/0228-targeted-overrides-append-to-skills.md) | targeted overrides append to the named skill | accepted |
| [ADR-0229](adr/0229-hook-enforcement-reference-file.md) | Hook Enforcement lives in a reference file | accepted |
| [ADR-0230](adr/0230-scan-by-grep-in-plan-skill.md) | The plan skill scans tests by grep | accepted |
| [ADR-0231](adr/0231-commit-counter-by-path.md) | reserve-id commits the counter by path | accepted |
| [ADR-0232](adr/0232-separate-build-log-check-script.md) | the build log check is its own script | accepted |
| [ADR-0233](adr/0233-one-line-for-both-stops.md) | One stop line for both stops | accepted |
| [ADR-0234](adr/0234-skip-step-logs-in-guard.md) | Skip the step log folder in the guard | active |
| [ADR-0235](adr/0235-clear-environment-in-runner.md) | Clear the environment in the runner | active |
| [ADR-0236](adr/0236-hook-launcher-project-root.md) | Run every hook through a launcher from the project root | active |
| [ADR-0237](adr/0237-block-forced-adds.md) | Block forced adds with a guard and a CI check | active |
| [ADR-0238](adr/0238-coordinator-prs-in-the-carve-out.md) | Coordinator PRs ride the existing merge-guard | active |
| [ADR-0239](adr/0239-two-stateless-git-scripts.md) | Check history with two stateless git scripts | active |
| [ADR-0240](adr/0240-migration-ledger-outside-the-pack.md) | migration ledger outside the pack | accepted |
| [ADR-0241](adr/0241-generated-backlog-index.md) | generated backlog index checked in CI | accepted |
| [ADR-0242](adr/0242-check-pr-into-main-in-ci.md) | CI checks the branch and commit count of a PR into main | accepted |
| [ADR-0243](adr/0243-check-reads-chart-titles.md) | the history check reads titles from the chart | accepted |
| [ADR-0244](adr/0244-queue-item-contract.md) | queue items name their step in item.md | accepted |
| [ADR-0245](adr/0245-refuse-commit-on-initiative.md) | reserve-id.mjs refuses --commit on initiative/* | accepted |
| [ADR-0246](adr/0246-replay-with-merge-tree.md) | Replay with git merge-tree, not a working tree | accepted |
| [ADR-0247](adr/0247-step-tags-by-version.md) | Find step commits by version tag and move tags by delete | accepted |
| [ADR-0248](adr/0248-ship-replacement-route.md) | Ship uses the replacement branch route for chore | accepted |
| [ADR-0249](adr/0249-resume-with-session-id.md) | Resume with the session id from the stream | active |
| [ADR-0250](adr/0250-setup-compares-tool-and-flags.md) | Compare tool and flags, not the timestamp | active |
| [ADR-0251](adr/0251-stack-choice.md) | Stack choice | accepted |
| [ADR-0252](adr/0252-codeql-advanced-setup.md) | Run CodeQL from a workflow file | accepted |
| [ADR-0253](adr/0253-branch-cleanup-job.md) | Delete merged head branches from a scoped CI job | accepted |
| [ADR-0254](adr/0254-stack-choice.md) | Stack choice | accepted |
| [ADR-0255](adr/0255-launcher-fails-closed.md) | A guard command exits 2 when the launcher fails | accepted |
| [ADR-0256](adr/0256-forced-add-blocks-what-it-cannot-read.md) | The forced-add guard blocks what it cannot read | accepted |
| [ADR-0257](adr/0257-stack-choice.md) | Stack choice | active |
| [ADR-0258](adr/0258-stack-choice.md) | Stack choice | active |
| [ADR-0259](adr/0259-stack.md) | Stack and approach | accepted |
| [ADR-0260](adr/0260-merge-queue-merges-not-rebases.md) | The merge queue merges the initiative branch into the PR branch | accepted |
| [ADR-0261](adr/0261-merge-order-from-version-column.md) | Merge order comes from the chart Version column | accepted |
| [ADR-0262](adr/0262-running-and-ready-live-in-the-control-area.md) | The driver keeps running and ready in the control area | accepted |
| [ADR-0263](adr/0263-serial-path-without-concurrency-field.md) | A chart without a Concurrency field keeps the serial path | accepted |
| [ADR-0264](adr/0264-steps-end-at-ready-the-queue-merges.md) | A step ends at ready and the driver runs the merge queue | accepted |
| [ADR-0265](adr/0265-worktrees-copy-setup-output.md) | The driver copies git-ignored setup output into each worktree | accepted |
| [ADR-0266](adr/0266-rule-anchor-format.md) | Rule anchor format and lookup | accepted |
| [ADR-0267](adr/0267-portable-timeout.md) | Portable timeout through perl alarm | accepted |
| [ADR-0268](adr/0268-manifest-confinement.md) | Confine manifest removal | accepted |
| [ADR-0269](adr/0269-boot-file-and-commands.md) | Keep developer files at install | accepted |
| [ADR-0270](adr/0270-scan-stays-skill-text.md) | The scan stays a skill instruction | active |
| [ADR-0271](adr/0271-adr-home-and-migration.md) | ADR home in docs/adr and migration 0009 | accepted |
| [ADR-0272](adr/0272-consistency-check-additions.md) | Consistency check additions | accepted |
| [ADR-0273](adr/0273-human-settings-check.md) | Human-only settings check | accepted |
| [ADR-0274](adr/0274-gate-write-takes-bash.md) | gate-write takes Bash calls | accepted |
| [ADR-0275](adr/0275-baseline-by-suite-name.md) | Baseline failures match by suite name | accepted |
| [ADR-0276](adr/0276-clean-clone-by-script.md) | Clean clone through a script | accepted |
| [ADR-0277](adr/0277-single-source-generators.md) | One standard generates both outputs | accepted |
| [ADR-0278](adr/0278-leave-existing-style.md) | Setup leaves an existing output style | accepted |
| [ADR-0279](adr/0279-date-and-semicolon-rules.md) | Dates and semicolons follow the writing standard | accepted |
| [ADR-0280](adr/0280-name-standard-in-briefs.md) | Briefs name the standard | accepted |
| [ADR-0281](adr/0281-one-brand-guard-allowlist-file.md) | One brand guard allowlist file | accepted |
| [ADR-0282](adr/0282-workflow-lint-tooling-and-scope.md) | Workflow lint tooling and scope | accepted |
| [ADR-0283](adr/0283-settings-check-and-human-stop.md) | Settings check script and the human stop | accepted |
| [ADR-0284](adr/0284-ci-runs-suites-in-shards.md) | CI runs the suites in shards | accepted |
| [ADR-0285](adr/0285-unit-class-tier-effort-table.md) | Unit class, tier, and effort table | accepted |
| [ADR-0286](adr/0286-postmortem-coverage-by-line.md) | Postmortem coverage by line | accepted |
| [ADR-0287](adr/0287-queue-polls-checks-json.md) | Queue polls checks as JSON | accepted |
| [ADR-0288](adr/0288-shared-prose-rules-module.md) | Shared prose rules module | accepted |
| [ADR-0289](adr/0289-prose-baseline-ratchet.md) | Prose baseline ratchet | accepted |
| [ADR-0290](adr/0290-prose-scope-and-enforcement-points.md) | Prose scope and enforcement points | accepted |
| [ADR-0291](adr/0291-archetype-manifest-format.md) | Archetype manifest format | accepted |
| [ADR-0292](adr/0292-override-resolver-and-protected-rules.md) | Override resolver and protected rules | accepted |
| [ADR-0293](adr/0293-archetype-command.md) | Archetype command | accepted |
| [ADR-0294](adr/0294-p3-archetype-gates.md) | P3 archetype gates | accepted |
| [ADR-0295](adr/0295-pack-source-in-src.md) | Pack source in src | accepted |
| [ADR-0296](adr/0296-activate-script-existing-commands.md) | Activate script runs existing commands only | accepted |
| [ADR-0297](adr/0297-plan-only-coordinator-pr-check.md) | Plan-only coordinator PRs skip the full suite | accepted |
| [ADR-0298](adr/0298-archive-after-green-ci.md) | An initiative step archives after green CI | accepted |
| [ADR-0299](adr/0299-queue-reverts-stale-version-commit.md) | The queue reverts a stale version commit and detaches after every run | accepted |
| [ADR-0300](adr/0300-exact-path-brand-guard-skip.md) | Exact-path skip for the brand guard allowlist files | accepted |
| [ADR-0301](adr/0301-refuse-step-merge-outside-queue.md) | merge-guard refuses a merge from a step session | accepted |
| [ADR-0302](adr/0302-queue-resolves-shared-file-conflicts.md) | The queue resolves shared-file conflicts | accepted |
| [ADR-0303](adr/0303-git-isolation-in-test-runners.md) | Git isolation in the test runners | accepted |
| [ADR-0304](adr/0304-ready-file-helper-and-recovery.md) | A helper writes the ready file and the driver recovers a bad one | accepted |
| [ADR-0305](adr/0305-reply-time-clock-check.md) | Reply time clock check | accepted |
| [ADR-0306](adr/0306-reread-files-at-the-branch-point.md) | Reread files at the branch point | accepted |
| [ADR-0307](adr/0307-steps-read-their-queue-items.md) | Steps read their queue items | accepted |
| [ADR-0308](adr/0308-report-ci-duration-in-workflow-metrics.md) | Report CI duration in workflow metrics | accepted |
| [ADR-0309](adr/0309-drain-ready-prs-after-a-queue-failure.md) | Drain ready PRs after a queue failure | accepted |
| [ADR-0310](adr/0310-driver-runs-the-approved-setup-command.md) | Driver runs the approved setup command | accepted |
| [ADR-0311](adr/0311-stop-ci-waits-on-a-conflicting-pr.md) | Stop CI waits on a conflicting PR | accepted |
| [ADR-0312](adr/0312-renumber-colliding-ids-in-the-merge-queue.md) | Renumber colliding ids in the merge queue | accepted |
| [ADR-0313](adr/0313-regenerate-in-a-separate-commit.md) | Regenerate in a separate commit after every base merge | accepted |
| [ADR-0314](adr/0314-coordinator-status-view-and-events.md) | Coordinator status view and event notices | accepted |
| [ADR-0315](adr/0315-coordinator-merge-command.md) | A coordinator merge command | proposed |
| [ADR-0316](adr/0316-check-decision-rows-in-the-build-log.md) | Check the Decisions rows in the build log | accepted |
| [ADR-0317](adr/0317-coordinator-task-scripts.md) | Coordinator task scripts and a shell section | accepted |
| [ADR-0318](adr/0318-question-asks-the-human.md) | Question asks the human something | accepted |
| [ADR-0319](adr/0319-clock-from-a-post-tool-use-hook.md) | The clock comes from a PostToolUse hook | accepted |
| [ADR-0320](adr/0320-ship-removes-plan-current-with-git-rm.md) | Ship removes plan/current with git rm | accepted |
| [ADR-0321](adr/0321-replies-name-actors-by-role.md) | Replies name actors by role | accepted |
| [ADR-0322](adr/0322-driver-ranks-startable-steps-by-chain.md) | Driver ranks startable steps by chain length | accepted |
| [ADR-0323](adr/0323-driver-hands-over-new-starts-after-restart.md) | Driver hands over new starts after a Restart | accepted |
| [ADR-0324](adr/0324-driver-takes-a-dead-lock.md) | Driver takes a dead lock | accepted |
| [ADR-0325](adr/0325-driver-keeps-worktrees-with-untracked-entries.md) | Driver keeps worktrees with untracked entries | accepted |
| [ADR-0326](adr/0326-driver-sweeps-merged-worktrees.md) | Driver sweeps merged worktrees | accepted |
| [ADR-0327](adr/0327-planned-restart-exits-75.md) | Planned restart exits 75 | accepted |
| [ADR-0328](adr/0328-lifecycle-commands-as-flags.md) | Lifecycle commands as flags | accepted |
| [ADR-0329](adr/0329-clean-tree-check-with-no-bypass.md) | Clean-tree check with no bypass | accepted |
| [ADR-0330](adr/0330-uninstall-from-manifest-and-markers.md) | Uninstall from manifest and markers | accepted |
| [ADR-0331](adr/0331-baseline-by-suite-name.md) | Baseline failures match by suite name | accepted |
| [ADR-0332](adr/0332-clean-clone-by-script.md) | Clean clone through a script | accepted |
| [ADR-0333](adr/0333-coordinator-skip-uses-env-marker-and-lock.md) | Coordinator skip uses env marker and lock | proposed |
| [ADR-0334](adr/0334-postmortem-coverage-by-count.md) | Postmortem coverage by line | accepted |
| [ADR-0335](adr/0335-queue-polls-checks-json.md) | Queue polls checks as JSON | accepted |
| [ADR-0336](adr/0336-shared-brand-guard-allowlist.md) | One brand guard allowlist file | accepted |
| [ADR-0337](adr/0337-workflow-lint-tooling.md) | Workflow lint tooling and scope | accepted |
| [ADR-0338](adr/0338-settings-check-and-human-stop.md) | Settings check script and the human stop | accepted |
| [ADR-0339](adr/0339-hook-check-pass-rule.md) | Hook check pass rule and driver wiring | accepted |
| [ADR-0340](adr/0340-driver-clears-merged-ready-files.md) | Driver clears ready files of merged steps | accepted |
| [ADR-0341](adr/0341-driver-stop-summary.md) | Driver prints a stop summary | accepted |
| [ADR-0342](adr/0342-step-sessions-receive-the-clock.md) | Step sessions receive the clock | accepted |
| [ADR-0343](adr/0343-steps-never-stop-on-pending-migrations.md) | Steps never stop on pending migrations | accepted |
| [ADR-0344](adr/0344-suite-marker-silences-strict-hook.md) | Suite marker silences the strict hook for a step session | accepted |
| [ADR-0345](adr/0345-ship-deletes-the-feature-id-file.md) | Ship deletes the feature id file | accepted |
| [ADR-0346](adr/0346-unit-report-fields.md) | Unit report fields | accepted |
| [ADR-0347](adr/0347-queue-restores-the-files-it-wrote.md) | The queue restores the files it wrote when a run fails | accepted |
| [ADR-0348](adr/0348-build-log-marker-script.md) | Build log marker script | accepted |
| [ADR-0350](adr/0350-duplicate-id-check-in-check-mode.md) | Duplicate id check in check mode only | accepted |
| [ADR-0349](adr/0349-cancel-superseded-pull-request-runs.md) | Cancel superseded pull request runs | accepted |
| [ADR-0351](adr/0351-check-phase-start-against-first-commit.md) | Check each phase Start against its first artifact commit | accepted |
| [ADR-0352](adr/0352-step-sessions-use-a-private-temp-folder.md) | Step sessions use a private temp folder | accepted |
| [ADR-0355](adr/0355-check-marker-order-in-the-build-log.md) | Check marker order in the build log | accepted |
| [ADR-0354](adr/0354-delivery-archives-driver-state-in-the-git-folder.md) | Delivery archives driver state in the git folder | proposed |
| [ADR-0353](adr/0353-docs-class-for-units-with-no-test.md) | Docs class for units with no test | proposed |
| [ADR-0356](adr/0356-background-suite-runs-name-a-long-timeout.md) | Background suite runs name a long timeout | accepted |
| [ADR-0358](adr/0358-anchor-edit-cause-in-test-impact-scan.md) | Anchor edit cause in the test impact scan | accepted |
| [ADR-0357](adr/0357-sentinel-gets-its-own-call.md) | The sentinel gets its own call | accepted |
| [ADR-0360](adr/0360-setup-appends-required-ignore-lines.md) | Setup appends required ignore lines | accepted |
| [ADR-0363](adr/0363-monitor-expiry-and-rearm.md) | Monitor expiry and re-arm | accepted |
| [ADR-0359](adr/0359-design-first-and-root-paths.md) | Design first and root paths | accepted |
| [ADR-0361](adr/0361-pin-update-marker.md) | Pin update marker | accepted |
| [ADR-0362](adr/0362-driver-queues-green-archived-pr.md) | Driver queues a green archived step PR | accepted |
| [ADR-0364](adr/0364-marker-inside-phase-block.md) | Marker inside the phase block | accepted |
| [ADR-0367](adr/0367-setup-refuses-boot-file-link.md) | Setup refuses a link at the boot file path | accepted |
| [ADR-0366](adr/0366-done-fields-any-order-and-early-check.md) | Done fields in any order and an early unit check | accepted |
| [ADR-0368](adr/0368-approval-commit-on-step-branch.md) | A human approval lands as a commit on the step branch | proposed |
| [ADR-0370](adr/0370-retrospective-check-and-ready-read-back.md) | Retrospective in every step and a ready read-back | accepted |
| [ADR-0365](adr/0365-baseline-command-key.md) | Baseline command key in product.yml | accepted |
| [ADR-0369](adr/0369-activate-waits-for-first-check.md) | Activation waits for the first CI check | accepted |
| [ADR-0371](adr/0371-grep-q-pipefail-style-test.md) | Style test for grep -q under pipefail | accepted |
| [ADR-0374](adr/0374-local-skill-evaluation-suite.md) | Local skill evaluation suite | accepted |
| [ADR-0372](adr/0372-gate-write-root-file-and-cd.md) | gate-write accepts a root file and resolves a path after cd | accepted |
| [ADR-0373](adr/0373-local-web-console.md) | Optional local web console | accepted |
| [ADR-0377](adr/0377-langfuse-reporter-for-skill-evaluation.md) | Langfuse reporter for skill evaluation | accepted |
| [ADR-0375](adr/0375-codex-e2e-script-outside-the-runner.md) | The Codex end-to-end script sits outside the runner glob | accepted |
| [ADR-0376](adr/0376-codex-e2e-trust-record-and-auth-copy.md) | Hand-made trust record and a copied sign-in in a temp CODEX_HOME | accepted |
| [ADR-0378](adr/0378-doc-manifests-and-docs-check.md) | Doc manifests and the docs check | accepted |
| [ADR-0379](adr/0379-docs-write-rule-inside-gate-write.md) | The docs write rule lives in gate-write | accepted |
| [ADR-0380](adr/0380-ship-checks-doc-updates-and-append-only-adrs.md) | Ship checks doc updates and append-only ADRs | accepted |
| [ADR-0381](adr/0381-process-reference-triggered-by-flow-sources.md) | A process reference that the flow sources trigger | accepted |
| [ADR-0384](adr/0384-eval-brief-isolation.md) | Eval brief isolation and permissions | accepted |
| [ADR-0382](adr/0382-watcher-counts-seen-events.md) | The watcher counts seen event lines | accepted |
| [ADR-0383](adr/0383-reserve-ids-above-the-base-counter.md) | Reserve ids above the base counter | accepted |
| [ADR-0389](adr/0389-driver-records-live-stops.md) | The driver records live stops | accepted |
| [ADR-0385](adr/0385-status-view-reads-git-for-uncommitted-entries.md) | The status view reads git for uncommitted entries | accepted |
| [ADR-0386](adr/0386-reuse-a-suite-run-for-an-unmoved-tree.md) | Reuse a suite run for an unmoved tree | accepted |
| [ADR-0387](adr/0387-build-log-check-unit-mode-and-time-skew.md) | Build log check unit mode and time skew | accepted |
| [ADR-0388](adr/0388-suite-time-limit-in-the-runner.md) | The runner limits each suite with an inline Perl program | accepted |
| [ADR-0390](adr/0390-stop-hook-rejects-a-false-ready-reply.md) | The reply writing Stop hook rejects a false Ready reply | accepted |
| [ADR-0391](adr/0391-ship-compares-manifests-with-the-base.md) | Ship compares doc manifests with the base | accepted |
| [ADR-0393](adr/0393-ci-installs-langfuse-packages-in-one-job.md) | CI installs the Langfuse packages in one job | accepted |
| [ADR-0394](adr/0394-trace-each-process-step-to-a-rule.md) | Trace each process step to a rule | accepted |
| [ADR-0395](adr/0395-free-resume-needs-a-stop-record.md) | A free resume needs a recorded stop | accepted |
| [ADR-0396](adr/0396-suite-slots-default-two.md) | Suite slots default to two | accepted |
| [ADR-0397](adr/0397-shared-doc-resolver-ships-empty.md) | The shared doc resolver lists only approved docs | accepted |
| [ADR-0392](adr/0392-a-step-waits-for-the-pipeline-run.md) | A step waits for the pipeline run of the PR head | accepted |
| [ADR-0398](adr/0398-gate-write-keeps-steps-in-their-worktree.md) | gate-write keeps a step inside its worktree | accepted |
| [ADR-0399](adr/0399-docs-check-reads-paragraphs-and-triggers.md) | The docs check reads paragraph length, history words, and trigger reasons | accepted |
| [ADR-0400](adr/0400-skill-rule-text-moves-to-references.md) | Rule text moves from large skills to reference files | accepted |
| [ADR-0405](adr/0405-scan-causes-fold-into-existing-bullets.md) | Scan causes fold into existing bullets | accepted |
| [ADR-0406](adr/0406-edits-finish-before-the-full-suite.md) | Edits finish before the full suite | accepted |
| [ADR-0407](adr/0407-chart-checks-are-standards-rules.md) | Chart checks are standards rules | accepted |
| [ADR-0408](adr/0408-renumber-reports-what-it-skips-and-misses.md) | The renumber reports what it skips and misses | accepted |
| [ADR-0412](adr/0412-check-only-component-docs-for-active-chart-links.md) | Check only component docs for active chart links | accepted |
| [ADR-0414](adr/0414-eval-clone-install-and-brief-containment.md) | Eval clone install and brief containment | proposed |
| [ADR-0413](adr/0413-split-ci-shards-by-suite-weight.md) | Split CI shards by suite weight | accepted |
| [ADR-0411](adr/0411-name-the-iteration-log-apart-from-the-pr-changelog.md) | Name the iteration log apart from the PR changelog | accepted |
| [ADR-0410](adr/0410-docs-check-imports-prose-sentence-rules.md) | The docs check imports the prose sentence rules | accepted |
| [ADR-0409](adr/0409-forced-add-guard-skips-inert-quotes-in-gh-calls.md) | The forced-add guard skips inert quotes in gh pr and gh issue calls | accepted |
| [ADR-0403](adr/0403-strict-banner-explains-itself-with-no-quiet-path.md) | The strict banner explains itself and gains no quiet path | accepted |
| [ADR-0402](adr/0402-reservation-reads-sibling-worktree-counters.md) | Reservation reads sibling worktree counters | accepted |
| [ADR-0401](adr/0401-queue-and-driver-wait-for-the-pipeline-run.md) | The merge queue and the driver wait for the pipeline run | accepted |
