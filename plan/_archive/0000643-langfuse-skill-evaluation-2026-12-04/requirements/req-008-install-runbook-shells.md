---
title: "Requirement: REQ-008 - The runbook works in zsh and bash"
summary: "Connect the runner works in zsh and bash, names its folder, and generates the start-up keys."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-008 - The runbook works in zsh and bash

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Source:** US-004, queue item `langfuse-runbook-zsh-and-folder`
**Priority:** must-have

## User Story

As a maintainer on macOS, I paste the runbook commands into zsh, so that the keys load and the install runs.

## Functional Requirements
- Each shell block in "Connect the runner" works in zsh and bash. No block uses `read -p`.
- "Connect the runner" states that its commands run from the root of this repo.
- The start-up keys section states that the reader chooses the values. It gives a script that appends them to `.env` with `openssl rand -hex 16`.
- "Connect the runner" loads the keys from the Langfuse `.env` file with `grep` and `cut`, so that no key appears on screen. It also gives a prompt for keys that the web page created.

## Acceptance Criteria
- [ ] AC-1: each block parses in both shells
  - Given each shell block of "Connect the runner"
  - When `bash -n` and, if present, `zsh -n` read it
  - Then each exits 0
- [ ] AC-2: the keys load in both shells
  - Given a sample `.env` file in a temporary home folder
  - When each shell runs the block that loads the keys
  - Then both variables hold the sample values and nothing prints
- [ ] AC-3: the guide states the folder and the key script
  - Given the guide
  - When a test reads it
  - Then "Connect the runner" names the repo root, and the guide appends `LANGFUSE_INIT_PROJECT_SECRET_KEY` with `openssl rand -hex 16`

## Dependencies
- REQ-006.
