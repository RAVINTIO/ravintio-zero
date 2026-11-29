---
title: "Verification Report - 0000619-activate-accepts-early-branch"
summary: "Execution evidence for the acceptance criteria of REQ-001 and REQ-002."
---
# Verification Report - 0000619-activate-accepts-early-branch

## Set-up

The step needs no service. The agent ran the activate script against a bare `origin` and a work repo in a temp folder. A fake `gh` logs its calls. It also ran the script by hand in a second temp repo. That run shows the dry-run and block output.

## Criteria

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1: an early branch activates from a named draft | Ran `test-0000619-req-001-activate-named-draft.sh`. Ran the script with `--dry-run` and the draft path in a repo whose `origin` holds `initiative/0000500-demo` with no draft. | verified | The suite exits 0. The dry run prints the resume plan and exits 0, with no `holds no draft` text. The suite shows one `pr create`, the base `initiative/0000500-demo`, status `active` on the feature branch, and the backlog chore commit kept. |
| REQ-001 AC-2: no draft still blocks and shows the path form | Ran the suite. Ran the script with no draft in the temp repo. | verified | Exit 1 with `I-B Activate: Blocked: no charted draft in plan/roadmap/. For an early initiative branch, pass the draft path`. No PR and no feature branch. |
| REQ-001 AC-3: an unsafe or uncharted path blocks | Ran the suite with a path outside the root, a symlinked folder, and a `proposed` draft. | verified | Each run exits 1 with `Blocked:`. Each cuts no feature branch. |
| REQ-002 AC-1: the standards name the early-branch order | Ran `test-0000619-req-002-early-branch-standards.sh`. Read both anchors in `roadmap-standards.md`. | verified | 3 checks pass. The `rm-early-branch-chart` and `rm-early-branch-activate` anchors hold the required terms. |
| REQ-002 AC-2: both trees match | Ran the same suite and `sync-installed.mjs --check`. | verified | The suite compares the two files and passes. The sync check exits 0. |
| U-3: the architecture overview describes the change | Searched `docs/architecture-overview.md` for `0000619`. | verified | The file holds the sentence, and the `Last updated:` line names this feature. |

## Not verifiable

None.
