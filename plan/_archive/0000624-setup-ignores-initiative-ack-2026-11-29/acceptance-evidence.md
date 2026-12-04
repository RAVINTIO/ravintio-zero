# Acceptance evidence - 0000624-setup-ignores-initiative-ack

## Checks

- Library audit: no library added.
- Semantic correctness: 1 requirement and 3 acceptance criteria map to `test-0000624-req-001-ignore-initiative-ack.sh`, in both test trees. All 11 assertions pass.
- Impact suites: 0000357 req-004, 0000493 req-004, 0000042 req-010, 0000164 req-008, 0000025 req-004, 0000039 req-001-002, and 0000031 req-004 pass.
- Consistency check: clean. `prose-check.mjs check`: exit 0.
- Baseline: the P0 run on the base commit shows 517 feature suites passed and 3 failed. The 3 failures are the known baseline suites `test-0000037-req-004`, `test-0000318-req-004`, and `test-0000450-req-004`. `baseline-failures.md` lists them. The run printed `OS gap: local macos, CI ubuntu, windows`.
- Full suite: left to CI, as the chart row for long local runs allows. P4 waits for green CI before it writes `ready`.
- Self-corrections: 0.

## Security

No critical or high finding. Overall risk low. See `plan/current/security-report.md`.

## Execution evidence

Five of five criteria are `verified` by running `setup.sh` and `setup.ps1` in scratch repos. No criterion is `not-verifiable`. See `plan/current/verification-report.md`.

## Search evidence

`command -v pwsh` printed `/opt/homebrew/bin/pwsh`, so the agent ran `setup.ps1`. No report names a missing program.

## Docs edit pass

Changed docs: `docs/architecture-overview.md`, `docs/decisions-index.md`, and the changelog. Cycles: 1. The reviewer made no change. Final `prose-check.mjs` exit code: 0.

## Notes

None.
