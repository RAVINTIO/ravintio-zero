---
title: "Acceptance Evidence - 0000743-implement-preflight-and-linters"
summary: "Checks, security findings, and execution evidence for the step PR."
status: "active"
version: "0.1.0"
---
# Acceptance Evidence - 0000743-implement-preflight-and-linters

## Checks

| Check | Result |
|-------|--------|
| Full suite in a clean clone | 595 feature suites and 19 regression suites passed, 0 failed |
| Baseline comparison | no new failure, and the baseline lists none |
| OS gap | local macOS, CI Ubuntu and Windows |
| Lint | the prose, docs, pack facts, and installed copy checks passed |
| Test pre-flight | passed |
| Archetype gates | no gates installed |
| Library audit | no package added |
| Typecheck and build | no command for pack text |
| Self-corrections | one in P3, and one fix after the base merge |

The first P3 run failed `test-0000646-req-001-how-zero-works.sh`. The docs edit pass had split a flow doc item into two sentences. The base merge then pushed the same doc past its word limit. The step shortened the item.

A second base merge brought steps 9 and 14. After it, the 42 suites at risk, the new suites of those steps, and the lint checks passed locally. No full local run covered that head, so CI on this pull request does.

That merge passed the 1720 line cap by one. One anchor line joined its bullet, and all skill files now hold 1720 lines.

## Security

No critical or high finding.

| ID | Severity | State |
|----|----------|-------|
| S-001 | medium | accepted: P2 runs the lint commands that `design.md` names, and no human reads it before P2 in an initiative step |
| S-002 | low | accepted: no script checks the `Lint:` line |

## Execution evidence

- The named pre-flight command exited 0 on a clean clone. It exited 1 on a planted file and named it.
- The installed copy check exited 1 after a planted difference.
- The two rules sit in `src/ravintio-zero/skills/ravintio-implement/SKILL.md`. The template line is at `src/ravintio-zero/templates/design.template.md:27`.
- No hook file changed.
- `unverified (docs only)`: no run observed a later agent that obeys the two rules.

## Docs edit pass

One cycle on `docs/how-zero-works.md` and the changelog. The final `prose-check.mjs` exit code is 0.
