---
title: "Requirement: REQ-001 - Doc and line-window causes"
summary: "The scan lists suites that read an edited doc, its limits, a trace anchor, or a fixed line window."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Doc and line-window causes

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000888-plan-scan-causes-for-doc-readers-and-pins
**Source:** US-001 and US-002 (backlog 0000864, 0000828, 0000676, 0000856)
**Priority:** must-have

## User Story

As a plan author, I list each suite that reads an edited doc or a fixed line window. A doc edit or a longer script header then breaks no suite in CI.

## Functional Requirements
- The `Living doc edit` text of `piv-cause-fixture-pinned` also names the heading grep, the manifest `limits` readers, and the trace anchor grep.
- The same bullet holds a `Line window` cause. It greps the tests for `sed -n` and `head -` on each edited file.
- The scan section plus the causes file hold 25 non-blank lines or fewer.

## Acceptance Criteria
- [ ] AC-1: Doc readers
  - Given the causes file in both trees
  - When `rule_text piv-cause-fixture-pinned` runs
  - Then the text holds `Living doc edit`, `limits`, `how-zero-works-trace.tsv`, and `each edited rule anchor`
- [ ] AC-2: Line window
  - Given the causes file in both trees
  - When `rule_text piv-cause-fixture-pinned` runs
  - Then the text holds `Line window`, `sed -n`, `head -`, and `pushes a pinned line out of the window`
- [ ] AC-3: Existing pins hold
  - Given the edited causes file
  - When the scan suites `test-0000383`, `test-0000562`, `test-0000567`, and `test-0000887` run
  - Then every assertion passes and the scan holds 25 lines or fewer

## Dependencies
- REQ-002 and REQ-003 edit files in the same skill.
