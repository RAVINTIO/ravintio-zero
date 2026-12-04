---
title: "Verification report - 0000644-governed-living-docs"
summary: "Execution evidence for each acceptance criterion."
---
# Verification report - 0000644-governed-living-docs

## What ran

The agent copied the pack into a scratch consumer repo with one doc, then ran setup, the check, the hook, and ship. It also ran `setup.ps1` with `pwsh` in a second scratch repo. It ran the check on this repo.

## Results

| Requirement | Method | Outcome | Observation |
|-------------|--------|---------|-------------|
| REQ-001 | Run the check in the scratch repo and in this repo | verified | Exit 0 on a clean repo. This repo prints `docs-check: ok (388 files)` in 0.1 seconds. Missing manifest and unlisted heading cases run in the req-001 suite. |
| REQ-002 | Add a 21-word step and a stamp, then run the check | verified | Exit 1 with `sentence-too-long` and `history-marker` lines |
| REQ-003 | Send a Write of a doc with no manifest to the installed `gate-write` | verified | Exit 2, and the message names `docs/manifest/missing.md.yml` |
| REQ-004 | Edit a hook on a branch with a manifest that names hooks, then run ship | verified | Exit 1 with `docs/guide.md NOT updated`. ADR cases run in the req-004 suite. |
| REQ-005 | Run `setup.sh` and `setup.ps1` | verified | Both write the schema, the README, and the manifests. The workflow file holds the check. The pre-commit case runs in the req-005 suite. |
| REQ-006 | Read the skill and template files | verified | The rule anchors hold the required text. No run observed an agent that follows them. |
| REQ-007 | Run the check on this repo | verified | No breach and no warning |
| REQ-008 | Read the standard and the plan skill | verified | The three rule anchors hold the required text |

## Not verified

- No live agent run followed the skill rules.
- At the time of this report, no GitHub Actions run includes the added workflow step.
