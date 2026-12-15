---
title: "Domain Glossary - P0 start order and baseline timing"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - P0 start order and baseline timing

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000895-p0-start-order-and-baseline-timing
**Version:** 0.224.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Sentinel | The file `plan/.orchestrator-active`. It holds the feature id and opens the `gate-write` gate for `plan/current/`. | marker | ravintio-zero |
| Run file | One of `plan/.run-mode` and `plan/.run-speed`. Each holds the value that the build log records at P0. | none | ravintio-zero |
| Baseline | The list of suites that fail on the base commit. P3 compares its run against it. | baseline failures | ravintio-zero |
| Suite run line | A build log line of the form `Suite run: {baseline or P3} ended ({ISO-8601 timestamp}, {minutes} minutes)`. | none | ravintio-zero |
| CI log | The text output of one CI run, with a timestamp at the start of each line. | none | ravintio-zero |
