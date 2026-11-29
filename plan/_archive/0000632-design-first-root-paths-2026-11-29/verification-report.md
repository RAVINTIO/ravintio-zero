# Verification Report - 0000632-design-first-root-paths

## What ran

The agent ran `ravintio-zero/hooks/enforcement/gate-write.mjs` with Bash tool input on stdin. It ran each case in the P3 worktree, with `plan/current/design.md` present or moved aside.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| AC-1 Design first | Hook trigger with no `design.md`, then with it | verified | `echo x > src/foo.txt` exits 2 with no design. The sub-bullet names this block. |
| AC-2 Root paths | Hook trigger with a bare name after `cd`, then with a root path | verified | `cd plan/current && echo x > bare.md` exits 2. `echo x > plan/current/bare.md` exits 0. |
| AC-3 Existing text kept | `test-0000632-req-001-design-first-root-paths.sh` and `test-0000631-req-001-sentinel-own-call.sh` | verified | Both suites report 0 failures. |

## Notes

- The agent restored `design.md` after the no-design trigger. `git status` showed no change.
- The rule text is skill prose, so the hook runs confirm the stated causes and the suites confirm the wording.
