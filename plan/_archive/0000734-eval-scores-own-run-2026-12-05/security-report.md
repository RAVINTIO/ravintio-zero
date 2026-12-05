# Security Report - The eval runner scores only the brief's own run

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000734-eval-scores-own-run
**Version:** 0.190.0

## Summary

**Overall Risk Assessment:** medium
**Components Reviewed:** ravintio-zero
**Review Scope:** code review of `src/ravintio-zero/scripts/eval-run.mjs`, by a fresh-context subagent, before the fixes

No critical or high finding stays open.

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | high | injection | ravintio-zero | An inherited `GIT_DIR` pointed the clone clean-up at the source repo | The runner drops the git location variables | mitigated |
| S-002 | high | config | ravintio-zero | A brief could plant links in the output folder that the unsandboxed runner followed | The runner writes new plain files and refuses a linked brief folder | mitigated |
| S-003 | medium | config | ravintio-zero | A process that a brief leaves running could swap an output path between the check and the write | Stop the process group of each brief. Keep the output folder outside every sandbox temp folder. | open |
| S-004 | medium | config | ravintio-zero | A copied or linked run folder could score | The runner needs a plain folder with a build log that the clone did not hold. A copy with an edited log still scores. | mitigated |
| S-005 | medium | config | ravintio-zero | Settings could fail open, and no live run proves how `claude` applies them | The runner also passes `--settings` and `strictAllowlist`. Run one live eval and check the sandbox. | open |
| S-006 | medium | data-exposure | ravintio-zero | A brief keeps the model login variables and can read files outside the clone, other than three credential folders | The runner drops push tokens and denies web tools. Use a login with a spend limit for evals. | open |
| S-007 | low | data-exposure | ravintio-zero | The reflog named the source path | The runner clears the reflog | mitigated |
| S-008 | low | config | ravintio-zero | Hooks that a `--repo` project tracks run outside the sandbox | The standard names `--repo` as trusted input | accepted |
| S-009 | low | config | ravintio-zero | `--claude-args` can widen a brief | The maintainer types the arguments. The standard says they can widen a brief. | accepted |
| S-010 | informational | config | ravintio-zero | The clone keeps the tracked `plan/.orchestrator-strict` | It is a project setting and not run state | accepted |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A brief changes the source repo | git push or a file write | ravintio-zero | low | high | no remote, sandbox, edits kept in the clone | not proven by a live run |
| A brief sends data out | network or web tool | ravintio-zero | low | medium | no allowed domain, web tools denied | the model API sees what the brief reads |

## Risk register check

| Risk | State |
|------|-------|
| R-001 stub tests cannot prove a real start | open, see S-005 |
| R-002 a brief reads outside its clone | open, narrowed, see S-006 |
| R-003 managed settings widen a brief | accepted |

## Recommendations

1. Run one live eval after delivery and check that the sandbox blocks a write outside the clone.
2. Stop the process group of each brief before the runner reads its results.
3. Use a login with a spend limit for eval runs.
