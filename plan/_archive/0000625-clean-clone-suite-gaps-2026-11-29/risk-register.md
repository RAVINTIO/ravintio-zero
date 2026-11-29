---
title: "Risk Register - Clean-clone suites set up what they need"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Clean-clone suites set up what they need

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000625-clean-clone-suite-gaps
**Version:** 0.163.0
**Overall Risk Level:** low

> Every entry is specific to this feature.

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A skip hides a real regression. The hooks path check no longer fails in a clone that never ran setup. | medium | low | Each skip names its reason. The suite still asserts a non-empty value, and `test-0000160-req-002-runtime-names.sh` checks that setup writes the path. | open |
| R-002 | technical | Another suite pins the text of the three suites. | low | low | The plan lists `test-0000042-req-009-pack-identifiers.sh`, which names the 0000037 suite. The step logs a `Rework:` line for any pin it updates. | open |
| R-003 | operational | A regression test copies `ravintio-zero/` and `docs/` and slows the suite. | medium | low | The copy holds about 7 MB. Only one test copies the tree. | open |
| R-004 | technical | The new tests leave files in the repo or a shared temp folder. | low | medium | Each test uses `mktemp -d` and removes only its own folder with a trap. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A test can run `git init` and `git clone` under `mktemp -d`. | The tests skip with a named reason and the step reports the gap. | open |
| A-002 | Both test trees stay identical. | A mirror check fails and the step syncs the trees. | open |
