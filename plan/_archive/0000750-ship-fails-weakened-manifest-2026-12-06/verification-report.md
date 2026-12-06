# Verification report - 0000750-ship-fails-weakened-manifest

## What ran

- The agent ran `docs-check.mjs ship` from the repo root against the initiative branch.
- The agent ran it again in a scratch clone of the step branch. A probe commit there added `mode: starter` and raised `limits.words` from 800 to 900.
- The new suite runs the same command in 52 fixture repos.

## Acceptance criteria

| Requirement | Criterion | Method | Outcome | Observation |
|-------------|-----------|--------|---------|-------------|
| REQ-001 | AC-1 starter mode on a base manifest | CLI probe in a scratch clone | verified | Exit 1, `starter-added` for `docs/manifest/how-zero-works.md.yml` |
| REQ-001 | AC-2 a starter manifest from `init` | Suite world, `init` then commit | verified | Exit 0, no finding |
| REQ-001 | AC-3 a base starter manifest | Suite world | verified | Exit 0, no `starter-added` line |
| REQ-002 | AC-1 removed globs | Suite world, quoted, narrowed, and removed globs | verified | One line per base glob, exit 0 |
| REQ-002 | AC-2 raised limits | CLI probe and suite world | verified | `raised limits.words from 800 to 900` in the probe. A lowered limit prints nothing. |
| REQ-002 | AC-3 deleted or renamed manifest | Suite worlds for delete, rename, and doc move | verified | One line per glob of the base manifest |
| REQ-003 | AC-1 uncommitted revert | Suite worlds, including a deleted schema | verified | Exit 1 with `starter-added` |
| REQ-003 | AC-2 unreadable manifest or schema at `HEAD` | Suite worlds for a link, a duplicate key, and a schema link | verified | Exit 1 with `invalid-manifest` or `schema-removed` |
| REQ-003 | AC-3 PR body rule | Suite assertion on rule `docs-ship-check` | verified | The rule names `weakened:` and the PR body |

## Not verified

- A real PR body: the ship skill text names the copy step, and the agent runs it at P4.
- The ship run on this branch prints `docs/decisions-index.md NOT updated`. Ship adds the ADR row in Step 3.
