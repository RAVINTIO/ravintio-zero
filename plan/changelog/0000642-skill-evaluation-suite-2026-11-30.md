# Changelog (0000642-skill-evaluation-suite, 30 Nov 2026)

**Feature:** Skill evaluation suite
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `scripts/eval-run.mjs` clones the repo once for each fixed brief and runs `claude -p` in the clone. It scores each run from `workflow-metrics.mjs`: 100 minus 20 for each breach, with a floor of 0. A failed run scores 0.
- The runner exits 2 when the environment sets `CI` or `GITHUB_ACTIONS`, and when the maintainer omits `--yes`. No workflow job runs it.
- Three fixed briefs sit in `scripts/eval-briefs/`.
- `standards/skill-evaluation-standards.md` documents the command, the options, and the score.
- The architecture overview, the dependency graph, the decisions index, and both `component.yml` files describe the suite. ADR-0372 records the decision.
- Three new suites cover the change in both test trees. The agent removed backlog entry 0000174.

## Why

A skill edit had no before-and-after score. Backlog entry 0000174 asked for a runner over fixed briefs. The chart of initiative 0000613 set the rule that it runs locally on request and never in CI.

## Deviations

- The briefs live in `scripts/eval-briefs/` and not in a new `evals/` folder. A new top-level pack folder needs a README table row, and `gate-write` cannot list `README.md` in the design. The agent logged a cosmetic requirement change.
- The agent ran units U1 to U4 inline and dispatched one subagent, for the docs edit pass.

## Validation results

- The full suite passed in a clean clone: 564 feature suites and 19 regression suites, with no failure. An earlier run failed 2 suites over the README row and the move fixed them.
- The agent did not verify a real `claude -p` run. It needs paid calls on the maintainer's account.

## Skipped phases

None.
