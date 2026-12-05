---
title: "Scope - 0000734-eval-scores-own-run"
summary: "Boundaries of the runner isolation and scoring fix."
status: "active"
version: "0.1.0"
---
# Scope - 0000734-eval-scores-own-run

**Feature:** 0000734-eval-scores-own-run
**Version:** 0.190.0

## In Scope

- REQ-001: score only the brief's own run folder.
- REQ-002: clear run state and the `origin` remote from each clone.
- REQ-003: write sandbox and permission settings in each clone.
- The evaluation standard and the living docs for the runner.

## Out of Scope

- A live paid eval run.
- The briefs, the score formula, and the Langfuse report.

## Deferred

- Pack install in each clone (backlog entry 0000758). It blocks a meaningful live score.
