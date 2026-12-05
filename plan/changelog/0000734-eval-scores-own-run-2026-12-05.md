---
title: "Changelog - 0000734-eval-scores-own-run"
summary: "The eval runner isolates each brief clone and scores only the run that the brief created."
status: "active"
version: "0.1.0"
---
# Changelog (0000734-eval-scores-own-run, 05 Dec 2026)

**Feature:** The eval runner scores only the brief's own run
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Each brief clone starts with no inherited run state, no `origin` remote, and no reflog.
- The runner writes sandbox and permission settings in the clone, and passes them on the command line.
- The runner scores only a new run folder that the brief created. Otherwise the brief scores 0 with the note `no run folder`.
- The child environment drops initiative variables, push tokens, and git location variables.
- The runner follows no link that a brief plants in the output folder.

## Why

Six brief runs in two live evaluations stopped at P0 on denied permissions. The runner then scored the plan folder that each clone inherited (backlog entries 0000722 and 0000724, ADR-0382).

## Deviations

The P3 security review added hardening that the plan did not list. The requirements and ADR-0382 describe it.

## Validation results

- A clean-clone full suite passed before the security fixes. Eleven targeted suites passed on the final commit.
- The security review found 2 high findings, and the step fixed both. Three medium findings stay open (backlog entry 0000756).
- No live eval ran. A real `claude` start with the clone settings stays unproven.
- A brief clone holds no installed pack skill in this repo (backlog entry 0000754).

## Skipped phases

None.
