---
title: "Retrospective: 2026-12-06 - Ship fails a weakened manifest"
summary: "A review of the run that made ship compare doc manifests with the merge base."
status: "closed"
---
# Retrospective: 2026-12-06 - Ship fails a weakened manifest

**Mode:** run
**Subject:** 0000750-ship-fails-weakened-manifest
**Date:** 2026-12-06

## Summary

The run made ship fail a base manifest that gains starter mode, and report removed globs and raised limits. It ran about two hours up to the CI wait, with three rework lines and 9 of 9 criteria verified.

## What helped

- The implementer reported a schema gap that the plan missed, before P3 (`Rework: REQ-003` line in the build log).
- The security review probed 13 bypass forms in scratch repos and found one real hole (`S-001` in `plan/_archive/0000750-ship-fails-weakened-manifest-2026-12-06/security-report.md`).
- The baseline ran in a clean clone beside the P2 suite. P3 then had a verdict on the base commit (`Baseline` line in the build log).

## What slowed the work

- The P1 bypass list named manifest forms and no input from the working tree. That caused two of the three rework lines (`plan/postmortems/2026-12-06-guard-read-the-working-tree-for-its-schema.md`).
- The base merge brought a clashing ADR number and four clashing backlog ids. The collision script has no command line, so the agent renumbered by hand (`Id collisions` line in the build log).
- The P3 fix moved the tree, so P3 ran the full suite a second time (`P3 full suite` line in the build log).

## Keep

- Run the security review as a hunt for bypasses of the changed guard, with probes in scratch repos (`security-report.md` in the archive).
- Read both sides of a compare from commits, so an uncommitted edit hides nothing (ADR 0391).

## Change

- Ask in the plan rule where a guard reads each input (`plan/postmortems/2026-12-06-guard-read-the-working-tree-for-its-schema.md`).
- Give `id-collisions.mjs` a command line and make it skip a file that the agent already renamed (`Id collisions` line in the build log).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Ask where a guard reads each input | pack maintainer | `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | A suite that reads the rule | 0000809, which names the postmortem |
| Give `id-collisions.mjs` a command line | pack maintainer | `src/ravintio-zero/scripts/id-collisions.mjs` | A suite that runs the command | 0000810, which names this retrospective |
