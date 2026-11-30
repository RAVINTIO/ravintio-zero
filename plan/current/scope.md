---
title: "Scope - 0000635-commit-p3-reports"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - 0000635-commit-p3-reports

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000635-commit-p3-reports
**Version:** 0.177.0

## In Scope

- A validate skill rule `p3-commit-reports` that commits each P3 report by explicit path and logs the P3 block after the first.
- A `resume-detect.mjs` finding `untracked P3 report: no P3 block`.
- The resume reference row and the text of check 12.
- The Resume findings paragraph in `docs/architecture-overview.md`.
- Both pack trees and both test trees.

## Out of Scope

- Reports of other phases.
- Any change to ship or `build-log-check.mjs`.
- A finding for a tracked report with no P3 block.

## Deferred

Nothing deferred.
