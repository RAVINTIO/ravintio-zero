---
title: "Acceptance Evidence - 0000734-eval-scores-own-run"
summary: "Checks, security findings, and execution evidence for the eval runner change."
---
# Acceptance Evidence - 0000734-eval-scores-own-run

## Checks

| Check | Result |
|-------|--------|
| Baseline suite, clean clone of the base commit | 588 feature and 19 regression suites passed |
| Full suite, step worktree, end of P2 | 607 passed, 1 failed. The failed suite is `test-0000031-req-001-rename.sh`, which reads clones under `.t/` (backlog entry 0000760). |
| Full suite, clean clone, before the security fixes | 589 feature and 19 regression suites passed |
| Eleven targeted suites on the final commit | passed |
| `node --check`, prose check, docs check, installed copy sync, backlog index | passed |
| Archetype gates | no gates installed |
| Library audit | no dependency added |

Self-correction cycles: 1, for the security review. The full suite did not run again locally after that cycle. CI runs it on the PR.

OS gap: local macos, CI ubuntu and windows.

## Security

The review found 2 high findings, and the step fixed both. No critical or high finding stays open. Three medium findings stay open (backlog entry 0000772):

- A process that a brief leaves running could swap an output path.
- No live run shows how a real `claude` applies the clone settings.
- A brief keeps the model login variables and can read most files outside its clone.

See `security-report.md` in the run archive.

## Execution

The runner ran against this worktree with a stub command. The inherited open run scored 0 with the note `no run folder`. The clone held no remote, no run state, and no initiative variable. The run and the suite verified all nine acceptance criteria.

One claim stays `unverified (docs only)`: a real `claude` applies the sandbox and permission settings. The chart barred a live eval run in this step. Entry 0000771 also limits a live score, because a clone holds no installed skill.

## Docs edit pass

The pass changed `docs/adr/0384-eval-brief-isolation.md`, `docs/architecture-overview.md`, and `skill-evaluation-standards.md` in one cycle. The security fixes then edited the ADR and the standard again. The final `prose-check.mjs` exit code is 0.
