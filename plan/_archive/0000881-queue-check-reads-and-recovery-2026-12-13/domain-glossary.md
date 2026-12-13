---
title: "Domain Glossary - Queue check reads and recovery"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Queue check reads and recovery

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000881-queue-check-reads-and-recovery
**Version:** 0.214.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Held run | A workflow run of the head commit whose status stays `queued` and never reaches a runner | queued run | ravintio-zero |
| Recovery commit | One empty commit that the queue pushes to the PR branch to start new runs | empty commit | ravintio-zero |
| Pending limit | The time `MQ_PENDING_MS` that a listed check may stay `pending` before the queue reads the run conclusion | none | ravintio-zero |
| Run conclusion | The `conclusion` field of a workflow run, such as `success` or `failure` | none | ravintio-zero |
| Billing failure | A GitHub Actions stop that quotes failed payments or a spending limit | none | ravintio-zero |
