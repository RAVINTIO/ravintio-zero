---
title: "Requirement: REQ-002 - setup text passes the prose check"
summary: "Each Markdown file that setup writes passes the pack prose check."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - setup text passes the prose check

**Source:** US-001
**Priority:** must-have

## User Story

As a new user, I commit what setup wrote, so that the commit hooks pass on the first try.

## Functional Requirements
- Each Markdown file that setup writes passes `prose-check.mjs check --files`.
- Setup keeps a file that exists.

## Acceptance Criteria
- [ ] AC-1: prose check
  - Given a fresh repo where `setup.sh codex` ran
  - When the prose check reads each new Markdown file
  - Then it exits 0
- [ ] AC-2: first commit
  - Given the same repo
  - When the user commits the setup output
  - Then the commit hooks pass

## Dependencies
- REQ-001
