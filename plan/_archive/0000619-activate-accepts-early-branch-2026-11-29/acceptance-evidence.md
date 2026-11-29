# Acceptance evidence - 0000619-activate-accepts-early-branch

## Checks

- Baseline on the base commit in a clean clone: 520 feature suites passed, 3 failed, and the regression suite passed 19 of 19. The 3 failures are the known baseline suites, and `baseline-failures.md` names them.
- The full suite on the step head runs in CI. The chart row for a full local run past the tool time limit allows this.
- New suite `test-0000619-req-001-activate-named-draft.sh`: 25 passed in each test tree.
- New suite `test-0000619-req-002-early-branch-standards.sh`: 3 passed in each test tree.
- Existing activate suites `test-0000399-req-001-activate.sh` and `test-0000043-req-003-roadmap-activate.sh`: 43 and 5 passed.
- The 20 suites that name `roadmap-standards.md`, plus the wording and process-substitution style suites, pass.
- `sync-installed.mjs --check` exits 0. `archetype-gates.mjs` finds no gate.
- Self-correction cycles: 0.
- OS gap: local macos, CI ubuntu and windows.

## Security

- 0 critical or high findings. Overall risk is low. See `plan/current/security-report.md`.

## Execution evidence

- REQ-001 AC-1 verified: the suite shows one PR into the early branch, status `active`, and no `holds no draft` text. A dry run by hand printed the resume plan and exited 0.
- REQ-001 AC-2 verified: a run with no draft exits 1 and the block line shows the draft-path form.
- REQ-001 AC-3 verified: a path outside the root, a symlink, and a `proposed` draft each exit 1 with no feature branch.
- REQ-002 verified: both anchors hold the required terms and the two trees match.
- Not verifiable: none.
