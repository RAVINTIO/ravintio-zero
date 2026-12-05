---
title: "Acceptance evidence - 0000735-watcher-relays-every-event"
summary: "Checks, security findings, and execution evidence for the autonomous gate."
---
# Acceptance evidence - 0000735-watcher-relays-every-event

## Cause

The watcher counted the build log lines it had read. A step that inserted a line above `## Summary` added nothing past that count. The list bullet named in backlog entry 0000687 was not the cause. See `plan/current/discovery.md` for the commits that show it.

## Checks

| Check | Result |
|-------|--------|
| Baseline on the base commit | 588 feature suites and 19 regression suites passed |
| New suite | 55 of 55 passed |
| Suites that name an edited file | 77 of 78 passed. The rename suite read the baseline clone in the scratch folder, and passed 13 of 13 after the clone was gone. |
| Full suite on the final code | Not run locally. CI runs it, under the chart row on long suite runs. |
| Docs, prose, sync, and consistency checks | passed |
| Archetype gates | none installed |
| Library audit, lint, typecheck, and build | no dependency, and the pack declares no such step |
| Self-correction cycles in P3 | 0 |

## Criteria coverage

| Criterion | Suite case | Run outside the suite |
|-----------|-----------|------------------------|
| AC-1 to AC-3 | REQ-001 cases | AC-1 verified live. AC-2 and AC-3 not verifiable. |
| AC-4 to AC-6 | REQ-002 cases | not verifiable |

`plan/current/verification-report.md` holds the live run.

## Security

Overall risk is low. No critical, high, or medium finding. `plan/current/security-report.md` lists three low and five informational findings.

## Docs edit pass

It changed `docs/adr/0382-watcher-counts-seen-events.md`, `docs/architecture-overview.md`, and `docs/how-zero-works.md` in 2 cycles. The final `prose-check.mjs` run exited 0.

## For the human

- `gate-write` blocked two writes of scratch files to the relative path `.t/`, one in P2 and one in P3. In P2 the unit then ran its commands separately with no log file. In P3 the agent dropped the script. Neither write happened by another route. Backlog entry 0000669 tracks the cause.
- A P2 review found one defect: a later step's repeated line on the serial path printed nothing. The fix and its test are in this branch. See `plan/postmortems/2026-12-05-watcher-serial-record-outlives-step.md`.
- Backlog entries 0000754 and 0000755 are new.
