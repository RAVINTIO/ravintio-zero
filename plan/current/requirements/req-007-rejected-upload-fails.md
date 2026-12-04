---
title: "Requirement: REQ-007 - A rejected upload fails the runner"
summary: "The runner exits non-zero and prints the server message when Langfuse rejects an event or an upload fails."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-007 - A rejected upload fails the runner

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Source:** US-001, queue item `langfuse-v4-otel`
**Priority:** must-have

## User Story

As a maintainer, I see the runner fail when Langfuse rejects an upload, so that I never trust a run that sent nothing.

## Functional Requirements
- If the score response reports a rejected score, the runner exits 1 and prints the server message for it.
- If the score response holds no score result, the runner exits 1.
- If a dataset, trace, or score request fails, the runner exits 1 and prints the server message.
- If the OTLP response reports rejected spans, or fewer traces leave the process than the run has rows, the runner exits 1.
- The score table and `results.json` stay in the output folder after a failed upload.
- Each printed message passes through the redaction of REQ-004 and holds at most 600 characters per failure.

## Acceptance Criteria
- [ ] AC-1: a 207 with a rejected event fails the run
  - Given a stub server that returns 207 with one rejected score
  - When the runner runs with `--langfuse`
  - Then it exits 1 and prints the server message
- [ ] AC-2: a refused trace upload fails the run
  - Given the installed packages and a stub server that returns 400 for the OTLP route
  - When the runner runs with `--langfuse`
  - Then it exits 1 and prints the server message
- [ ] AC-3: an accepted upload passes
  - Given a stub server that accepts every request
  - When the runner runs with `--langfuse`
  - Then it exits 0

## Dependencies
- REQ-001 and REQ-002.
