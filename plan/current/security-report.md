# Security Report - Langfuse skill evaluation

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Wave:** none
**Version:** 0.186.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** medium
**Components Reviewed:** ravintio-zero (the pack source under `ravintio-zero/` and its mirror under `src/ravintio-zero/`)
**Review Scope:** code review, dependency audit, threat model

The review found 0 critical, 0 high, 3 medium, 13 low, and 2 informational findings. The medium findings are one regression and one carried-over gap in `gate-write.mjs`, plus Langfuse keys that reach the child `claude` process. No finding lets an outside party run code or read a key without the maintainer's own action.

**Changes reviewed.** The ten commits from `9f2a2783` to `673b20cb` that touch `ravintio-zero`, `src`, or `docs`. The `src/ravintio-zero/` mirror matches six code and package files byte for byte (checked with `cmp`). The findings name the `ravintio-zero/` path only.

**Method.** The review read each changed file in full and ran the real hook on crafted commands. It compared the hook with its version on `origin/initiative/0000613-full-backlog`. It ran `npm audit --package-lock-only` on a copy of the package files in a new temporary folder. It scanned the changed files for key patterns and found no real key. The two test files that build fake keys do so at run time from split strings.

**Rating scale.** The review rates each finding by its worst realistic result in a maintainer-run, local tool. It does not lower a rating because the tool is local.

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | medium | injection | ravintio-zero | `ravintio-zero/hooks/enforcement/gate-write.mjs:254-261` and `:345-348`. Every `)` pops the saved folder, including the `)` that ends a `case` pattern. Inside a subshell, `(cd plan; case a in a) cd ..;; esac; echo x > a.txt)` passes with exit 0. The real shell writes `a.txt` at the project root, and the version before 0000643 blocked this command with exit 2. The change widens the guard here, so risk R-005 ("only narrows the guard") does not hold. | Track `case` patterns so a pattern `)` does not pop. Or mark a `)` as a close only when a matching `(` opened the current level and no `case` keyword is pending. Add a test for the `case` form. Correct R-005. | fixed (3cbb2452) |
| S-002 | medium | injection | ravintio-zero | `ravintio-zero/hooks/enforcement/gate-write.mjs:255-260` and `:346-354`. A redirect right after `)` resolves in the folder from inside the parentheses. A real shell resolves it in the outer folder. `(cd plan; true) > a.txt` and `echo $(cd src/comp; pwd) > a.txt` pass with exit 0, yet both write `a.txt` at the root. The old code passed both, and the new test (`test-0000643-req-005-gate-write-subshell.mjs`, the `out.txt` checks) pins the result as expected. A command substitution followed by a redirect is a form an agent writes in normal use. | Resolve a redirect after `)` in the outer folder (`saved.pop()` result) and update the two test lines. If the maintainer keeps the result, record it as an accepted gap in ADR 0372 and in the risk register. | fixed (3cbb2452) |
| S-003 | informational | injection | ravintio-zero | `ravintio-zero/hooks/enforcement/gate-write.mjs:365-369`. The hook ignores a `cd` inside a brace group or a function body, because the first word is `{`. `cd plan; { cd ..; }; echo x > a.txt` passes, and so does `(cd plan; f() { cd ..; }; f; echo x > a.txt)`. The version before 0000643 behaved the same way. The subshell fix does not claim to cover these forms. | Name brace groups and functions as known limits in the hook header. | accepted: named as a known limit in the hook header (3cbb2452) |
| S-004 | medium | data-exposure | ravintio-zero | `ravintio-zero/scripts/eval-run.mjs:245-250`. The `spawnSync` call sets no `env`, so the child `claude` process inherits `LANGFUSE_PUBLIC_KEY` and `LANGFUSE_SECRET_KEY`. The child runs an autonomous pipeline from a brief. A brief, or text the agent reads while it works, can cause the agent to print or commit a key. `scrubKeys` at line 251 cleans only `claude-output.txt`. It does not clean the clone, any commit, or any network call the agent makes. Test `test-0000643-req-004-no-key.sh` shows the child sees the keys (the stub prints them) and checks only the output file. The child needs neither key. | Pass the child an `env` copy with `KEY_VARIABLES` removed. Add a test that the stub sees no `LANGFUSE_` variable. | fixed (7adcf878) |
| S-005 | low | data-exposure | ravintio-zero | `ravintio-zero/scripts/eval-run.mjs:214-221` and `ravintio-zero/scripts/eval-langfuse/index.mjs:23-29`. Redaction matches the exact key string. A key that the output splits across lines, encodes in base64, or escapes in JSON survives. The `Authorization` header is Basic auth, which holds the key pair in base64. | Also redact the base64 form of `public:secret` and the JSON-escaped form. Document that redaction is exact-match only. | accepted: the standard names the exact-match limit (7adcf878) |
| S-006 | low | injection | ravintio-zero | `ravintio-zero/scripts/eval-run.mjs:109` and `:267`, and `ravintio-zero/scripts/eval-langfuse/index.mjs:35`. `--langfuse-module` imports any path as code in the runner process. That code reads the full environment, both keys included. The maintainer types the path, so the exposure is self-inflicted. The risk grows if a script or a copied command line supplies the value. | Name the option as code execution in the usage text and the standard. Refuse the option when the path sits inside a cloned run folder. | accepted: the standard names the option as code execution (7adcf878) |
| S-007 | low | dependency | ravintio-zero | `ravintio-zero/scripts/eval-langfuse/index.mjs:35`. The bare specifier `langfuse` resolves from `eval-langfuse/node_modules` first, then from every parent `node_modules` up to the filesystem root. If the maintainer skips `npm ci`, a `langfuse` package in `~/node_modules` or a parent folder loads with both keys. | Resolve the package from `eval-langfuse/node_modules` only. Use `createRequire` anchored on the folder, or check that the install path exists before the import. | fixed (7adcf878) |
| S-008 | low | dependency | ravintio-zero | `docs/langfuse-local-install.md:155`. The guide runs `npm ci` without `--ignore-scripts`. The lock file lists no install script for `langfuse`, `langfuse-core`, or `mustache`, so nothing runs today. A future version bump could add one. | Write `npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse` in the guide and the standard. | fixed (567c4868) |
| S-009 | low | config | ravintio-zero | `docs/langfuse-local-install.md:60` and `:64-88`. The guide says it binds every host port to `127.0.0.1`. The override file omits the `langfuse-ai-gateway` service. The upstream compose file publishes `${LANGFUSE_AI_GATEWAY_PORT}` on all interfaces and listens on `0.0.0.0`, so port 37331 (lines 95 and 104) reaches the local network. Upstream says an unconfigured gateway returns 503. The exposure grows if the maintainer sets gateway keys. | Add `langfuse-ai-gateway: ports: !override [127.0.0.1:37331:37331]` to the override file. Correct the claim until then. | fixed (567c4868) |
| S-010 | low | config | ravintio-zero | `docs/langfuse-local-install.md:34-48`. The script writes `.env` with the default umask, so the file is readable by other local users (mode 644 under umask 022). It holds the Postgres, ClickHouse, Redis, and MinIO passwords, `ENCRYPTION_KEY`, and `NEXTAUTH_SECRET`. | Run `umask 077` before the heredoc, or add `chmod 600 .env` after it. | fixed (567c4868) |
| S-011 | low | data-exposure | ravintio-zero | `docs/langfuse-local-install.md:145-147`. The guide shows `export LANGFUSE_SECRET_KEY=sk-lf-...`. A key typed this way lands in the shell history file. | Show `read -rs LANGFUSE_SECRET_KEY` followed by `export LANGFUSE_SECRET_KEY`. Or tell the reader to start the line with a space under `HISTCONTROL=ignorespace`. | fixed (567c4868) |
| S-012 | low | config | ravintio-zero | `ravintio-zero/scripts/eval-langfuse/index.mjs:43-44` and `ravintio-zero/standards/skill-evaluation-standards.md:100`. The runner does not check `LANGFUSE_BASEURL`. If the variable is unset, the SDK default sends the run to Langfuse cloud. If it holds a non-loopback `http://` address, the SDK sends the key pair in cleartext. The guide and the standard assume a local server. | Refuse or warn when `LANGFUSE_BASEURL` is unset, or when it is `http://` and not loopback. State the cloud default in the standard. | fixed (7adcf878) |
| S-013 | low | config | ravintio-zero | `ravintio-zero/scripts/eval-run.mjs:288`, `:290`, and `:251`. The default output folder is `os.tmpdir()/ravintio-eval-{timestamp}`. On Linux that is the shared `/tmp`, so another user can predict the name or plant a symlink there. `mkdirSync` and `writeFileSync` use default modes, so the clones and `claude-output.txt` can be world-readable. The default output path predates 0000643. This feature adds `results.json` and Langfuse data to it. | Create the default folder with `mkdtempSync` and mode 0700. | accepted: the default folder predates this feature, and the maintainer can pass `--out` |
| S-014 | low | injection | ravintio-zero | `ravintio-zero/scripts/eval-run.mjs:119` and `:239`. The runner refuses a `--ref` that starts with `-`, which closes option injection. The call passes no `--` and no commit check. `git checkout --quiet seed.txt` succeeds when `seed.txt` is a file path, restores the file, and stays on the old commit (reproduced). `results.json` then records a `ref` the clone never held. | Check the ref with `git rev-parse --verify --end-of-options "${ref}^{commit}"`. Then run `git checkout --detach` on the resolved hash. | fixed (7adcf878) |
| S-015 | low | injection | ravintio-zero | `ravintio-zero/scripts/eval-run.mjs:129-132` and `:243`. The runner reads each `*.md` file in `--briefs` and follows symlinks. The file text becomes the prompt of an autonomous agent. A brief folder from an untrusted source can send any readable file to the model API, and its text can steer the agent. A file named `.md` gives an empty brief name, so its clone path collapses into the output folder. | Reject symlinked briefs and empty names. State in the standard that the briefs folder is trusted input. | fixed (7adcf878) |
| S-016 | low | data-exposure | ravintio-zero | `ravintio-zero/scripts/eval-compare.mjs:62-65` and `:76-78`. The command prints `skill`, `model`, and brief names from `results.json` without filtering. A folder from another person can inject terminal escape sequences or table cells. A `null` entry in `briefs` throws a `TypeError` at line 67. No file write or process spawn results. | Strip control characters and `|` from printed values. Skip non-object entries. | accepted: the command reads folders that the maintainer names |
| S-017 | low | dependency | ravintio-zero | `docs/langfuse-local-install.md:5`, `:16`, and `:21-25`. The guide clones the upstream `main` branch with no tag. The upstream compose file now pulls the `:4` image tag and adds an AI gateway service. The guide says "Langfuse v3" and "7 containers", so the text is out of date. A mutable branch and mutable image tags change what the maintainer runs without notice. | Pin a release tag in `git clone --branch` and name the image tag. Correct the version and container count. | accepted: the guide still follows the upstream branch, so the maintainer reads the upstream release notes before an upgrade |
| S-018 | informational | config | ravintio-zero | `ravintio-zero/scripts/eval-run.mjs:237` and `:245`. The `claude` command runs in a clone of the `--repo` project. That project's own `.claude` settings, hooks, and `CLAUDE.md` take effect. For the default repo this is intended. For a repo from another person, the project hooks run as the maintainer. | State in the standard that `--repo` must name a trusted repo. | accepted: the standard names `--repo` as trusted input (7adcf878) |

## Dependency Audit

`npm audit --package-lock-only` ran against a copy of `package.json` and `package-lock.json` in a new temporary folder and reported **0 vulnerabilities**. The npm registry lists 3.39.2 as the latest `langfuse` release, last modified 2026-11-03. The 3.39.2 manifest has only `test` and `prepublishOnly` scripts, and the lock file sets no `hasInstallScript` flag on any package.

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| langfuse | 3.39.2 (exact pin, `package.json:6`) | none | low | accept-risk. Add `--ignore-scripts` (S-008). |
| langfuse-core | 3.39.2 (lock only, range `^3.39.2`) | none | low | accept-risk. The lock and its integrity hash fix the version. |
| mustache | 4.2.0 (lock only, range `^4.2.0`) | none | low | accept-risk. It ships a `bin` entry but no install script. |

The lock file (`package-lock.json:12-44`) carries `resolved` URLs on `registry.npmjs.org` and `sha512` integrity hashes for all three packages. The folder holds the only npm dependency in the pack. The default run never loads it, because `eval-run.mjs:263` imports `index.mjs` only under `--langfuse`, and `index.mjs:35` imports `langfuse` only inside `loadClient`.

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Command injection through the prompt, `--ref`, or `--claude-args` | A shell metacharacter in a value that reaches a child process | eval-run.mjs | low | high | Every call uses `spawnSync` with an argument array and no shell. The prompt follows `-p` as its value. `--ref` refuses a leading `-`. | `--claude-args` can add any `claude` flag, which is the maintainer's own authority. `--ref` accepts a pathspec (S-014). |
| Langfuse key leaves the machine or lands in a file | The child process, the output file, or an error message echoes a key | eval-run.mjs, index.mjs | low | high | Keys come from the environment only. `scrubKeys` and `redact` clean the output file and each error line. Test REQ-004 checks both. | The child inherits the keys (S-004). Redaction matches exact text only (S-005). |
| Crafted shell command passes the write gate | Subshell folder restore mis-tracks a `case` pattern or a redirect | gate-write.mjs | medium | medium | The restore blocks the leaks of `(cd src); echo x > a.txt`, `$(cd ..)` followed by a write, and nested subshells. | S-001, S-002, S-003. |
| Arbitrary code runs through the Langfuse client | `--langfuse-module`, or a planted `langfuse` package in a parent folder | eval-run.mjs, index.mjs | low | high | The maintainer types the path. The package resolves from a pinned install. | S-006, S-007. |
| Supply-chain compromise of a Langfuse dependency | A malicious release of `langfuse`, `langfuse-core`, or `mustache` | eval-langfuse | low | medium | Exact pin, lock file with hashes, no install scripts, and no load in the default run. | S-008 (`--ignore-scripts`). |
| Another person reads run output or keys on a shared machine | World-readable temp folder, `.env`, or shell history | eval-run.mjs, install guide | low | medium | Langfuse installs outside the repo. The guide says to keep keys in the environment. | S-010, S-011, S-013. |
| Run data goes to an unintended Langfuse server | Unset or wrong `LANGFUSE_BASEURL` | index.mjs | low | low | The guide sets the variable for the local server. | S-012. |
| Tampered `results.json` misleads or injects into a terminal | A folder from another person passed to `eval-compare.mjs` | eval-compare.mjs | low | low | The command only reads, parses JSON, and prints. It reads no environment variable and spawns nothing. | S-016. |

### Path traversal

- **Output folder.** `--out` resolves to an absolute path and the runner creates it with `mkdirSync`. The maintainer picks the path, so a traversal needs the maintainer's own input (S-013 covers the default folder).
- **Brief names.** The name comes from `readdirSync` and loses its `.md` suffix. A directory entry cannot hold a path separator, so a name cannot climb out of `--out`. The empty name from a file called `.md` collapses into the output folder (S-015).
- **`eval-compare` input.** The command reads `results.json` from two folders the maintainer names. It reads one fixed file name, joins it with `path.join`, and follows no value in the JSON as a path.
- **`--skill`.** The value reaches `git log` after `--` as a path filter and the Langfuse run name as text. It cannot add a git option.
- **`--repo` and clone.** `resolve()` makes the repo path absolute. A value that starts with `-` or names a remote helper such as `ext::` cannot reach `git clone` as an option or transport.

### Data exposure: what a trace holds

A trace holds the brief name, the skill name, the full skill commit, the model label, the `note` text, and the numeric scores. The `note` text comes from a fixed set of strings (`ok`, `N breaches`, `clone failed`, `ref not found`, `command exited N`, `timed out`, and similar). The dataset item input holds the brief name only. A trace holds no prompt, no model output, no file content, and no environment value. `results.json` and `results.md` hold the same fields, plus the criteria count and the token and cost figures. Neither holds stderr or stdout text. The full model output stays in `claude-output.txt` in the output folder, where S-005 and S-013 apply.

### Gate-write tokenizer cases

| Command (run against a design that lists only `src/comp`) | Before 0000643 | Now | Real shell result |
|-----|-----|-----|-----|
| `(cd src); echo x > a.txt` | pass (bypass) | block | a write at the root, so block is correct |
| `$(cd ..)` followed by a write | pass (bypass) | block | correct |
| `(cd plan); echo x > a.txt` | pass (bypass) | block | correct |
| Nested `(cd src; (cd comp); echo x > a.txt)` | pass | block | correct |
| Unmatched `)` after `cd src/comp` | pass | pass | no real shell result, the shell rejects the syntax |
| `(cd plan; true) > a.txt` | pass | pass | root write, so a bypass (S-002) |
| `echo $(cd src/comp; pwd) > a.txt` | pass | pass | root write, so a bypass (S-002) |
| `(cd plan; case a in a) cd ..;; esac; echo x > a.txt)` | block | pass | root write, so a new bypass (S-001) |
| `cd plan; { cd ..; }; echo x > a.txt` | pass | pass | root write, so a bypass (S-003) |

The hook still fails open. Its catch block at the end of the file exits 0 on any error, so a tokenizer exception passes the command. ADR-005 sets this design and 0000643 does not change it.

## Risk register check

The register lists six risks. The table states whether the code mitigates each one.

| ID | Mitigated by the code? | Evidence and gap |
|----|------------------------|------------------|
| R-001 key reaches a file, log, or output | Partly | Environment-only reads (`index.mjs:39-44`), `scrubKeys` (`eval-run.mjs:214-221`), `redact` (`index.mjs:23-29`, `eval-run.mjs:269` and `:315`), and the tracked-file test (`test-0000643-req-004-no-key.sh`). The scan of the changed files found no key. Gaps: S-004 and S-005. |
| R-002 no key at P3 | Yes, in code | `missingKeys` refuses before any brief runs (`eval-run.mjs:264-265`). The reporter tests use a fake client. The live run still needs the maintainer. |
| R-003 missing usage fields | Yes | `numberOrNull` and `readUsage` return null for each missing field (`eval-run.mjs:176-188`). The compare command prints `none` (`eval-compare.mjs:59`). |
| R-004 supply-chain exposure | Partly | Exact pin, lock file with hashes, and lazy import hold (see Dependency Audit). Gaps: S-007 and S-008. |
| R-005 gate-write blocks a passing command | The stated mitigation is wrong | The register says the change only narrows the guard. S-001 shows one command that now passes and used to block. The tests cover the subshell, nested, `$()`, unmatched `)`, brace, and redirect forms. They do not cover `case`. |
| R-006 pinned test or mirror check fails | Mirror holds, suite not run | The six code and package files match their mirror copies. This review did not run the test suite. |

## Recommendations

Ordered by priority (critical first):

1. Remove the Langfuse keys from the environment that `eval-run.mjs:245-250` passes to `claude` (S-004). Add a test that the stub sees none.
2. Fix the `case` pattern regression in `gate-write.mjs` and add a test for it (S-001). Then correct R-005 in the risk register.
3. Resolve a redirect after `)` in the outer folder, or record it as an accepted gap in ADR 0372 (S-002).
4. Add the `langfuse-ai-gateway` override to the install guide, set `umask 077` for `.env`, and add `--ignore-scripts` to the install command (S-009, S-010, S-008).
5. Resolve `langfuse` from the `eval-langfuse` folder only, and verify `--ref` as a commit (S-007, S-014).
6. Warn on an unset or non-loopback `LANGFUSE_BASEURL`, and create the default output folder with mode 0700 (S-012, S-013).
7. Pin the upstream Langfuse release in the guide and refresh its version and container count (S-017).
8. Clean the remaining low findings and name the trusted-input rules for briefs, `--repo`, and `--langfuse-module` in the standard (S-005, S-006, S-011, S-015, S-016, S-018).


## Status after the fix cycle

The fix cycle closed the three Medium findings. Commit 3cbb2452 closes S-001 and S-002 in `gate-write.mjs` and adds tests for the `case` form and the redirect form. Commit 7adcf878 closes S-004 in `eval-run.mjs`, so the child `claude` process gets no Langfuse variable. The register entry R-005 now lists the tested forms. The overall risk rating is low. No Critical or High finding stayed open at any point.
