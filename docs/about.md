---
version: "0.213.0"
feature: "0000880-closing-push-waits-for-the-pipeline-run"
updated: "2026-12-13"
---
# About

> This file is the canonical version record for this project.
> Do not edit manually. Discovery confirms version changes.

| Field | Value |
|-------|-------|
| Version | `0.213.0` |
| Last feature | `0000880-closing-push-waits-for-the-pipeline-run` |
| Updated | `2026-12-13` |

## What this is

RAVINTIO Zero is a specification-first pipeline for Claude Code and Codex. The
repository holds one component, `ravintio-zero`. It is a component pack of
standards, skills, hooks, templates, schemas, and setup scripts.

The pipeline runs five phases: discovery, plan, implement, validate and
accept, and ship. Sixteen skills drive it. Every change is a feature change
and runs the same pipeline. A small change is a small run.

RAVINTIO Zero ships no telemetry and makes no outbound network calls.
Observability belongs to the tool that runs the session.
