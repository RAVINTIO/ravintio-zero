---
title: "Requirement: REQ-003 - Console accepts only token and loopback requests"
summary: "Console accepts only token and loopback requests."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Console accepts only token and loopback requests

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000641-local-web-console
**Source:** US-003
**Priority:** must-have

## User Story

As a human on the loop, I start the console with a token, so that no other page or machine reaches it.

## Functional Requirements
- The server binds to `127.0.0.1` and has no option for another address.
- Each start prints a URL with a random token of at least 32 hex characters.
- Every request needs the token, and every POST checks `Origin`.

## Acceptance Criteria
- [ ] AC-1: missing or wrong token
  - Given a running console
  - When a GET arrives with no token and a second GET arrives with a wrong token
  - Then both get 403 and the body holds no run data
- [ ] AC-2: foreign Origin
  - Given a running console and a valid token
  - When a POST arrives with `Origin: http://evil.example`
  - Then it gets 403 and no script runs
- [ ] AC-3: loopback only
  - Given a running console
  - When the test reads the bound address
  - Then the address is `127.0.0.1` and `--host 0.0.0.0` stops the start with exit 1

## Dependencies
- None.
