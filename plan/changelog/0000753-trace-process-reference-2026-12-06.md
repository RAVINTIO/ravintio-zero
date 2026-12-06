---
title: "Changelog: 0000753-trace-process-reference"
summary: "Each step in docs/how-zero-works.md traces to a rule anchor, and a suite fails a step whose anchor or rule text differs."
status: "active"
version: "0.1.0"
---
# Changelog (0000753-trace-process-reference, 6 Dec 2026)

**Feature:** Trace each process reference step to a rule
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `tests/fixtures/how-zero-works-trace.tsv` maps each of the 59 steps to one rule anchor, a step hash, and a rule hash.
- `tests/helpers/process-trace.mjs` has a `check` mode and a `record` mode.
- `test-0000753-req-001-trace-process-reference.sh` fails a step with a missing or duplicate anchor, a changed rule or step, or no row.
- Ten rules gained an anchor. They sit in the orchestrator, plan, test-writer, implementer, validate, and ship skills, and in the roadmap standards.
- Initiative step 24 of `docs/how-zero-works.md` names the retrospective skill, because the doc must change when a traced skill changes.
- `docs/architecture-overview.md` describes the trace. ADR-0394 records the design.

## Why

A first draft of the doc passed its suite with 8 steps that the sources did not support. The trace makes an unsupported step fail a suite.

## Deviations

- The plan added an anchor `rm-delivery-retro` for initiative step 24. It cut the rule text of `rm-delivery-steps` and failed two suites, so steps 23 and 24 share `rm-delivery-steps`.

## Validation results

- The full suite passed in a clean clone: 616 feature suites and 19 regression suites.
- Security review: 0 critical, 0 high. Overall rating Low.

## Skipped phases

None.
