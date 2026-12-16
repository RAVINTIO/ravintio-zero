---
title: "Requirement: REQ-003 - Langfuse check name"
summary: "The workflow declares the check name that a ruleset can require."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Langfuse check name

**Feature:** 0000902-powershell-suites-and-ci-duration
**Source:** US-003
**Priority:** should-have

## User Story

As a repository admin, I can require the Langfuse client job, so that a red run blocks a merge.

## Functional Requirements

- The job declares `name: eval-langfuse-client` and a comment that marks it for the ruleset.

## Acceptance Criteria

- [ ] AC-1: declared name
  - Given the repo workflow
  - When a test reads the `eval-langfuse-client` job
  - Then the job holds that `name` line and keeps its pull request guard
