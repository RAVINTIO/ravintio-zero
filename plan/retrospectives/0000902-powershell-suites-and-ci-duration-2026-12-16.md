---
title: "Retrospective: 2026-12-16 - PowerShell suites and CI duration"
summary: "A blameless review of initiative step 26."
status: "closed"
---
# Retrospective: 2026-12-16 - PowerShell suites and CI duration

**Mode:** run
**Subject:** 0000902-powershell-suites-and-ci-duration
**Date:** 2026-12-16

## Summary

The step balanced the CI shards by suite time. It also named a setup crash and the Langfuse check.

## What helped

- CI logs gave a time for each suite, so measured data set the weights (ADR-0413).
- The security review found a fault that no test covered (commit 2209a374).

## What slowed the work

- Each local full run took about 35 minutes, and the step needed two after the baseline (build log `Suite run:` and `Tests run:` lines).
- The docs edit pass ran after the P2 full run, so that run went stale (commit bcd61766).

## Keep

- Size a CI change from the logs of several runs (ADR-0413).

## Change

- Run the docs edit pass before the P2 full run (commit bcd61766).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Run the docs edit pass before the P2 full run | ravintio-zero | src/ravintio-zero/skills | a run that reuses the P2 suite run | 0000932 |
