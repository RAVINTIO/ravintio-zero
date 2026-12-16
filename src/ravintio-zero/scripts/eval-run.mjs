#!/usr/bin/env node
/**
 * eval-run.mjs - run fixed briefs through the pipeline and print a score per brief (0000642 ADR-0374, 0000643).
 *
 * Usage: node eval-run.mjs --yes [--briefs dir] [--out dir] [--repo dir]
 *                          [--claude command] [--claude-args "args"] [--timeout seconds]
 *                          [--skill name] [--model name] [--ref ref] [--pass-env name]
 *                          [--langfuse] [--langfuse-module path]
 *
 * Each brief file in the briefs folder gets a fresh clone of the repo in {out}/{brief}/repo.
 * The runner skips a brief that is a symlink or has an empty or dot name (such as .md). If it
 * skips every brief, it exits 2. The briefs folder and the --repo project are trusted input.
 * The runner checks that --ref names a commit and checks out that commit detached (default HEAD).
 * It then prepares the clone (0000734 ADR-0384):
 *   - it removes plan/current, plan/current-initiative, and the run sentinels, and commits the removal
 *   - after a removal, main is the only local branch and points at that commit
 *   - it removes the origin remote, so the brief has no route back to the source repo
 *   - it clears the reflog, which names the source path
 *   - it runs the clone's ravintio-zero/setup.sh claude-code and commits what setup changes (0000903)
 *   - it checks that the installed skill under test starts with the text of the clone's source skill
 *   - it writes .claude/settings.local.json: the sandbox on, no start without it, no network domain,
 *     no web tool, and file edits accepted inside the clone only
 * It runs `claude -p {prompt} --output-format json` there. It adds `--model {name}` when --model is
 * given, then the same settings through `--settings`, `--strict-mcp-config`, and
 * `--setting-sources project,local`, and then your --claude-args. It scores the run folder
 * that the brief created, from the output of workflow-metrics.mjs: 100 minus 20 for each breach, with
 * a floor of 0. A run folder is a new plan/_archive folder, or a plan/current that the brief wrote.
 * Each needs a build-log.md that differs from the inherited one. A failed run scores 0. A run fails
 * when the ref does not exist, the runner cannot prepare the clone, the command exits non-zero or
 * times out, or the brief created no run folder.
 *
 * Setup and each command lead their own process group. The runner stops the group when the leader
 * exits, when the time limit ends, and on SIGINT, SIGTERM, SIGHUP, or SIGQUIT. It reads results after that. A process
 * that starts a new session leaves the group.
 *
 * Options:
 *   --skill   the skill under test, default ravintio-orchestrator. It names the skill commit.
 *   --model   a label for the results, default "default". It also goes to claude as --model.
 *   --ref     the commit, branch, or tag to check out in each clone, default HEAD.
 *   --pass-env         the name of one more variable for setup and the command. Repeat it for more.
 *   --langfuse         report the results to Langfuse after the table prints.
 *   --langfuse-module  a path to the Langfuse client module, in place of the langfuse package.
 *
 * The skill commit is the last commit in the clone that touched ravintio-zero/skills/{skill},
 * else HEAD of the clone. The runner reads the cost, the turn count, and the token counts
 * from the JSON the command prints. It reads the criteria count from the Outcome table in
 * verification-report.md in the run folder. Anything it cannot read becomes null.
 *
 * Output files in the output folder:
 *   results.md    the score table
 *   results.json  { skill, skillCommit, model, ref, briefs: [{ name, score, note, criteria,
 *                 toolCalls, tokens, costUsd }] }. eval-compare.mjs reads this file.
 *   {brief}/claude-output.txt   the output of the command for each brief
 *
 * With --langfuse, the runner checks LANGFUSE_PUBLIC_KEY and LANGFUSE_SECRET_KEY and loads the
 * client before any brief runs. It also needs LANGFUSE_BASE_URL. It exits 2 when the variable is
 * unset or empty, because the packages would then send the keys to Langfuse Cloud. It also exits 2
 * when the value starts with http:// and the host is not localhost, 127.0.0.1, or [::1].
 * The runner reads the keys from the environment only and never prints, logs, or writes a value.
 * The reporter loads only when you pass --langfuse. If Langfuse rejects any event or an upload
 * fails, the runner prints one line with the server message to stderr and exits 1. The score table
 * and results.json stay in the output folder. --langfuse needs Node.js 22 or later.
 *
 * --langfuse-module imports and runs the file as code with the full environment, so name only
 * a file you trust. Without it, the packages load from eval-langfuse/node_modules only.
 *
 * The suite runs locally on request and never in CI. The runner reads and writes no credential
 * of its own. Setup and the command get only these variables:
 *   - the shell basics, such as HOME, PATH, and TMPDIR, the LC_ variables, and the proxy variables
 *   - the ANTHROPIC_ and CLAUDE_ variables and XDG_CONFIG_HOME, so the maintainer's login works
 *   - the AWS_ variables with CLAUDE_CODE_USE_BEDROCK, the GOOGLE_ variables with CLAUDE_CODE_USE_VERTEX
 *   - each OTEL_ variable that holds no Langfuse key
 *   - each name that --pass-env gives. It refuses a LANGFUSE_, RAVINTIO_INITIATIVE_, RAVINTIO_STEP_,
 *     push token, SSH agent, or git location name.
 * The runner also drops the git location variables, such as GIT_DIR, from its own environment. The
 * command runs as the same user, so it could still read the parent process or the Langfuse .env
 * file. The output scrub is a second layer. It matches the exact key text, so it does not cover an
 * encoded key.
 *
 * Exit codes:
 *   0 - every brief got a score, a failed run included
 *   1 - the runner could not clone, read the briefs, or write the output folder, or the Langfuse
 *       report failed
 *   2 - refusal: CI environment, no --yes, no usable briefs, a missing Langfuse key, package,
 *       or LANGFUSE_BASE_URL, an unsafe LANGFUSE_BASE_URL, or a usage error
 *
 * Node.js built-ins only. The Langfuse client loads on request.
 */

import { spawn, spawnSync } from "node:child_process";
import { appendFileSync, existsSync, lstatSync, mkdirSync, readdirSync, readFileSync, realpathSync, rmSync, statSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join, resolve, sep } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";

const HERE = dirname(fileURLToPath(import.meta.url));
const METRICS = join(HERE, "workflow-metrics.mjs");
const DEFAULT_BRIEFS = join(HERE, "eval-briefs");
const PENALTY = 20;
const DEFAULT_TIMEOUT_SECONDS = 3600;
const DEFAULT_SKILL = "ravintio-orchestrator";
const DEFAULT_MODEL = "default";
const DEFAULT_REF = "HEAD";
const KEY_VARIABLES = ["LANGFUSE_PUBLIC_KEY", "LANGFUSE_SECRET_KEY"];
// Brief files whose name without .md is empty, ".", or "..". Each would put the clone outside its own folder.
const UNUSABLE_NAMES = [".md", "..md", "...md"];
const USAGE_FIELDS = ["input_tokens", "output_tokens", "cache_creation_input_tokens", "cache_read_input_tokens"];
const EMPTY_ITEMS = { criteria: null, toolCalls: null, tokens: null, costUsd: null };
// The paths that belong to an open run or an active initiative in the source repo.
const RUN_STATE = [
  "plan/current", "plan/current-initiative", "plan/.orchestrator-active", "plan/.orchestrator-ack",
  "plan/.run-mode", "plan/.run-speed", "plan/.feature-id",
];
// The variables that setup and a command get. Every other variable stays with the runner.
const PASSED_NAMES = [
  "HOME", "PATH", "USER", "LOGNAME", "SHELL", "TERM", "TMPDIR", "TZ", "LANG", "XDG_CONFIG_HOME",
  "SYSTEMROOT", "SYSTEMDRIVE", "WINDIR", "COMSPEC", "PATHEXT", "USERPROFILE", "APPDATA", "LOCALAPPDATA", "TEMP", "TMP", "PROGRAMFILES",
  "HTTP_PROXY", "HTTPS_PROXY", "NO_PROXY", "ALL_PROXY", "http_proxy", "https_proxy", "no_proxy", "all_proxy",
  "NODE_EXTRA_CA_CERTS", "SSL_CERT_FILE", "SSL_CERT_DIR",
];
const PASSED_PREFIXES = ["LC_", "ANTHROPIC_", "CLAUDE_"];
const BUFFER_LIMIT = 256 * 1024 * 1024;
// The wait for a stopped group to end, and for its pipes to close.
const STOP_WAIT_MS = 2000;
// Variables that tie a child to the run that started the runner.
const DROPPED_PREFIXES = ["LANGFUSE_", "RAVINTIO_INITIATIVE_", "RAVINTIO_STEP_"];
// A brief has no remote, so it needs no push token and no SSH agent.
const DROPPED_NAMES = ["GH_TOKEN", "GITHUB_TOKEN", "NPM_TOKEN", "SSH_AUTH_SOCK"];
// Each of these points git at a repo of its own, whatever -C says. A git hook sets some of them.
const GIT_LOCATION_NAMES = [
  "GIT_DIR", "GIT_WORK_TREE", "GIT_INDEX_FILE", "GIT_OBJECT_DIRECTORY", "GIT_ALTERNATE_OBJECT_DIRECTORIES",
  "GIT_COMMON_DIR", "GIT_NAMESPACE", "GIT_CONFIG_PARAMETERS", "GIT_CONFIG_COUNT",
];
const SETTINGS_FILE = ".claude/settings.local.json";
const CREDENTIAL_FOLDERS = ["~/.ssh", "~/.aws", "~/.config/gh"];
// Bash writes stay in the sandbox. The sandbox does not cover file edits or web tools, so the permissions do.
const BRIEF_SETTINGS = {
  sandbox: {
    enabled: true,
    failIfUnavailable: true,
    autoAllowBashIfSandboxed: true,
    allowUnsandboxedCommands: false,
    filesystem: { denyRead: CREDENTIAL_FOLDERS },
    network: { allowedDomains: [], strictAllowlist: true },
  },
  permissions: {
    defaultMode: "acceptEdits",
    blockWritesOutsideWorkingDirectories: true,
    allow: ["Skill", "Agent"],
    deny: ["WebFetch", "WebSearch", ...CREDENTIAL_FOLDERS.map((folder) => `Read(${folder}/**)`)],
  },
};

const PREAMBLE =
  "Run the RAVINTIO pipeline autonomously from P0 to P4 for the feature brief below. " +
  "Choose autonomous run mode and ship the change. Do not stop to ask the human.\n\n";

function refuse(message, code = 2) {
  process.stderr.write(`eval-run: ${message}\n`);
  process.exit(code);
}

function parseArgs(argv) {
  const opts = {
    yes: false,
    claude: "claude",
    claudeArgs: [],
    timeout: DEFAULT_TIMEOUT_SECONDS,
    skill: DEFAULT_SKILL,
    model: DEFAULT_MODEL,
    modelGiven: false,
    ref: DEFAULT_REF,
    langfuse: false,
    langfuseModule: undefined,
    passEnv: [],
  };
  const valueFlags = [
    "--briefs", "--out", "--repo", "--claude", "--claude-args", "--timeout",
    "--skill", "--model", "--ref", "--langfuse-module", "--pass-env",
  ];
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (arg === "--yes") {
      opts.yes = true;
    } else if (arg === "--langfuse") {
      opts.langfuse = true;
    } else if (valueFlags.includes(arg)) {
      const value = argv[++i];
      if (value === undefined) refuse(`${arg} needs a value`);
      if (arg === "--claude-args") opts.claudeArgs = value.split(/\s+/).filter(Boolean);
      else if (arg === "--timeout") opts.timeout = Number(value);
      else if (arg === "--pass-env") opts.passEnv.push(passableName(value));
      else if (arg === "--langfuse-module") opts.langfuseModule = resolve(value);
      else {
        if (arg === "--model") opts.modelGiven = true;
        opts[arg.slice(2)] = value;
      }
    } else {
      refuse(`unknown argument ${arg}`);
    }
  }
  if (!Number.isFinite(opts.timeout) || opts.timeout <= 0) refuse("--timeout needs a positive number of seconds");
  if (opts.ref.startsWith("-")) refuse("--ref needs a ref name, not an option");
  return opts;
}

// Returns a name that --pass-env may add, or refuses. Windows ignores letter case, so the check does too.
function passableName(name) {
  if (!/^[A-Za-z_][A-Za-z0-9_]*$/.test(name)) refuse("--pass-env needs a variable name");
  const upper = name.toUpperCase();
  if (DROPPED_NAMES.includes(upper) || GIT_LOCATION_NAMES.includes(upper) || DROPPED_PREFIXES.some((prefix) => upper.startsWith(prefix))) {
    refuse(`--pass-env never passes ${name}`);
  }
  return name;
}

export function scoreFromBreaches(breaches) {
  return Math.max(0, 100 - PENALTY * breaches);
}

// Lists the *.md files that are plain files with a name. A symlink or a file named .md counts as skipped.
function listBriefs(dir) {
  if (!existsSync(dir)) refuse(`briefs folder not found: ${dir}`);
  const entries = readdirSync(dir, { withFileTypes: true }).filter((entry) => entry.name.endsWith(".md"));
  const usable = entries.filter((entry) => entry.isFile() && !UNUSABLE_NAMES.includes(entry.name));
  return {
    skipped: entries.length - usable.length,
    briefs: usable
      .map((entry) => entry.name)
      .sort()
      .map((name) => ({ name: name.replace(/\.md$/, ""), path: join(dir, name) })),
  };
}

function archiveNames(repo) {
  const dir = join(repo, "plan", "_archive");
  return existsSync(dir) ? readdirSync(dir) : [];
}

function readBuildLog(dir) {
  const file = join(dir, "build-log.md");
  return existsSync(file) ? readFileSync(file, "utf8") : null;
}

// The text of every build log that the clone holds before the brief starts.
function buildLogsIn(repo) {
  const folders = [join(repo, "plan", "current"), ...archiveNames(repo).map((name) => join(repo, "plan", "_archive", name))];
  return folders.filter((dir) => lstatOrNull(dir)?.isDirectory()).map(readBuildLog).filter((log) => log !== null);
}

// True for a plain folder with a plain build-log.md, both inside the clone. A brief could link elsewhere.
function isPlainRunFolder(repo, dir) {
  if (!lstatOrNull(dir)?.isDirectory() || !lstatOrNull(join(dir, "build-log.md"))?.isFile()) return false;
  return realpathSync(dir).startsWith(`${realpathSync(repo)}${sep}`);
}

// The run folder is a new plan/_archive/{run}, else plan/current, which the runner removed before the
// brief started. Each needs a build-log.md that the clone did not already hold, so a restored plan or a
// copy of an earlier run scores nothing.
function findRunFolder(repo, before, inherited) {
  const own = (dir) => isPlainRunFolder(repo, dir) && !inherited.has(readBuildLog(dir));
  const archive = join(repo, "plan", "_archive");
  const fresh = archiveNames(repo)
    .filter((name) => !before.includes(name))
    .map((name) => join(archive, name))
    .filter(own)
    .sort((a, b) => statSync(b).mtimeMs - statSync(a).mtimeMs);
  if (fresh.length > 0) return fresh[0];
  const current = join(repo, "plan", "current");
  return own(current) ? current : null;
}

const git = (clone, ...args) => spawnSync("git", ["-C", clone, ...args], { encoding: "utf8" });
const lstatOrNull = (path) => lstatSync(path, { throwIfNoEntry: false }) ?? null;

// Commits what the runner or setup changed. main then becomes the only local branch, so a brief that
// switches branch finds the same files. Returns false if any step fails.
function commitPreparation(clone) {
  if (git(clone, "add", "-A").status !== 0) return false;
  if (git(clone, "diff", "--cached", "--quiet").status === 0) return true;
  const commit = git(clone, "-c", "user.name=ravintio-eval", "-c", "user.email=eval@localhost", "-c", "commit.gpgsign=false",
    "-c", "core.hooksPath=/dev/null", "commit", "-q", "--no-verify", "-m", "eval: prepare the clone");
  if (commit.status !== 0) return false;
  const heads = git(clone, "for-each-ref", "--format=%(refname:short)", "refs/heads").stdout.split("\n").filter(Boolean);
  for (const head of heads.filter((name) => name !== "main")) {
    if (git(clone, "branch", "-q", "-D", head).status !== 0) return false;
  }
  return git(clone, "branch", "-q", "-f", "main", "HEAD").status === 0;
}

// Removes the inherited run state from the index and the clone.
const removeRunState = (clone) => git(clone, "rm", "-r", "-q", "--ignore-unmatch", "--", ...RUN_STATE).status === 0;
const runStateGone = (clone) => RUN_STATE.every((path) => lstatOrNull(join(clone, path)) === null);

// Setup writes into .claude, so a link or a file there stops the run before setup starts.
function plainSettingsFolder(clone) {
  const folder = lstatOrNull(join(clone, ".claude"));
  return !folder || folder.isDirectory();
}

// Runs the clone's own setup, so the installed skills and hooks come from the ref. Returns a failure note or null.
async function installPack(clone, opts) {
  if (!lstatOrNull(join(clone, "ravintio-zero", "setup.sh"))?.isFile()) return "no pack setup";
  const ran = await runGroup("bash", ["ravintio-zero/setup.sh", "claude-code"], { cwd: clone, env: childEnvironment(opts), timeout: opts.timeout * 1000 });
  return ran.error || ran.timedOut || ran.status !== 0 ? "pack setup failed" : null;
}

// True when the installed skill starts with the source text. Setup appends override blocks after it.
function skillInstalled(clone, skill) {
  const read = (path) => (lstatOrNull(path)?.isFile() ? readFileSync(path, "utf8") : null);
  const source = read(join(clone, "ravintio-zero", "skills", skill, "SKILL.md"));
  const installed = read(join(clone, ".claude", "skills", skill, "SKILL.md"));
  return source !== null && installed !== null && installed.startsWith(source);
}

// Writes the sandbox and permission settings into the clone. It writes nothing through a symlink.
function writeSettings(clone) {
  const folder = lstatOrNull(join(clone, ".claude"));
  const file = folder && folder.isDirectory() ? lstatOrNull(join(clone, SETTINGS_FILE)) : null;
  if ((folder && !folder.isDirectory()) || (file && !file.isFile())) return false;
  mkdirSync(join(clone, ".claude"), { recursive: true });
  writeFileSync(join(clone, SETTINGS_FILE), `${JSON.stringify(BRIEF_SETTINGS, null, 2)}\n`);
  mkdirSync(join(clone, ".git", "info"), { recursive: true });
  appendFileSync(join(clone, ".git", "info", "exclude"), `\n/${SETTINGS_FILE}\n`);
  return true;
}

// Prepares a checked-out clone for a brief. Returns a failure note, or null when the clone is ready.
async function prepareClone(clone, opts) {
  // The check comes before setup, because setup makes an empty plan/current folder.
  if (!removeRunState(clone) || !runStateGone(clone)) return "cannot clear run state";
  if (git(clone, "remote", "remove", "origin").status !== 0) return "cannot remove origin";
  if (!plainSettingsFolder(clone)) return "unsafe clone settings path";
  const problem = await installPack(clone, opts);
  if (problem) return problem;
  if (!commitPreparation(clone)) return "cannot commit the clone";
  if (!skillInstalled(clone, opts.skill)) return "skill not installed from ref";
  // The clone entry in the reflog names the source path.
  if (git(clone, "reflog", "expire", "--expire=now", "--all").status !== 0) return "cannot clear the reflog";
  if (!writeSettings(clone)) return "unsafe clone settings path";
  return null;
}

// Writes a result file as a new plain file. A link that a brief planted at the path is removed, not followed.
function writeOutput(path, text) {
  rmSync(path, { recursive: true, force: true });
  writeFileSync(path, text, { flag: "wx" });
}

function scoreRun(runFolder) {
  const result = spawnSync(process.execPath, [METRICS, runFolder], { encoding: "utf8" });
  if (result.status !== 0) return { score: 0, note: "metrics unreadable", failed: true };
  const match = /Breaches: (\d+)\./.exec(result.stdout);
  if (!match) return { score: 0, note: "no Breaches line", failed: true };
  const breaches = Number(match[1]);
  return { score: scoreFromBreaches(breaches), note: breaches === 0 ? "ok" : `${breaches} breach${breaches === 1 ? "" : "es"}` };
}

// Parses the output of the command as JSON. It tries all of stdout, then the last non-empty line.
function parseResultJson(stdout) {
  const candidates = [stdout, ...stdout.split("\n").filter((line) => line.trim() !== "").slice(-1)];
  for (const text of candidates) {
    try {
      const value = JSON.parse(text);
      if (value && typeof value === "object") return value;
    } catch {
      // Try the next candidate.
    }
  }
  return null;
}

const numberOrNull = (value) => (typeof value === "number" && Number.isFinite(value) ? value : null);

function readUsage(stdout) {
  const json = parseResultJson(stdout);
  if (!json) return { toolCalls: null, tokens: null, costUsd: null };
  const usage = json.usage && typeof json.usage === "object" ? json.usage : {};
  const counts = USAGE_FIELDS.map((field) => numberOrNull(usage[field])).filter((count) => count !== null);
  return {
    toolCalls: numberOrNull(json.num_turns),
    tokens: counts.length > 0 ? counts.reduce((sum, count) => sum + count, 0) : null,
    costUsd: numberOrNull(json.total_cost_usd),
  };
}

function tableCells(line) {
  return line.trim().replace(/^\|/, "").replace(/\|$/, "").split("|").map((cell) => cell.trim());
}

// Counts the rows of the first table whose header has an Outcome column. Returns null with no such table.
function readCriteria(runFolder) {
  const file = join(runFolder, "verification-report.md");
  if (!lstatOrNull(file)?.isFile()) return null;
  const lines = readFileSync(file, "utf8").split("\n");
  for (let i = 0; i + 1 < lines.length; i++) {
    if (!lines[i].trim().startsWith("|") || !/^\s*\|?\s*:?-+:?\s*(\|\s*:?-+:?\s*)*\|?\s*$/.test(lines[i + 1])) continue;
    const column = tableCells(lines[i]).findIndex((cell) => cell.toLowerCase() === "outcome");
    if (column < 0) continue;
    let met = 0;
    let total = 0;
    for (let j = i + 2; j < lines.length && lines[j].trim().startsWith("|"); j++) {
      total += 1;
      if (tableCells(lines[j])[column] === "verified") met += 1;
    }
    return total > 0 ? { met, total } : null;
  }
  return null;
}

// Removes each key value from text. This second layer covers a key that reaches the output some other way.
function scrubKeys(text) {
  let result = text;
  for (const name of KEY_VARIABLES) {
    if (process.env[name]) result = result.split(process.env[name]).join("[redacted]");
  }
  return result;
}

// Setup and the command get the listed variables only. An OTEL_ variable that holds a key stays out.
function childEnvironment(opts) {
  const [publicKey, secretKey] = KEY_VARIABLES.map((name) => process.env[name]);
  const secrets = [publicKey, secretKey].filter(Boolean);
  if (publicKey && secretKey) secrets.push(Buffer.from(`${publicKey}:${secretKey}`).toString("base64"));
  const prefixes = [...PASSED_PREFIXES];
  if (process.env.CLAUDE_CODE_USE_BEDROCK) prefixes.push("AWS_");
  const names = [...PASSED_NAMES, ...opts.passEnv];
  if (process.env.CLAUDE_CODE_USE_VERTEX) {
    prefixes.push("GOOGLE_");
    names.push("CLOUD_ML_REGION");
  }
  const fold = process.platform === "win32" ? (name) => name.toUpperCase() : (name) => name;
  const listed = new Set(names.map(fold));
  return Object.fromEntries(Object.entries(process.env).filter(([name, value]) => {
    if (listed.has(fold(name)) || prefixes.some((prefix) => fold(name).startsWith(prefix))) return true;
    return name.startsWith("OTEL_") && !secrets.some((secret) => value.includes(secret));
  }));
}

// The leaders of the process groups that still run.
const groups = new Set();

// Stops a child and every process in its group. Windows has no process group, so only the child stops there.
function stopGroup(child) {
  try {
    if (process.platform === "win32") child.kill("SIGKILL");
    else process.kill(-child.pid, "SIGKILL");
  } catch {
    // The group has already ended.
  }
}

// Waits until no process of the group is left, for a short time at most.
async function groupEnded(pid) {
  if (process.platform === "win32") return;
  for (const end = Date.now() + STOP_WAIT_MS; Date.now() < end; ) {
    try {
      process.kill(-pid, 0);
    } catch {
      return;
    }
    await new Promise((done) => setTimeout(done, 20));
  }
}

// Runs a command as the leader of its own process group, and stops the group before it returns.
function runGroup(command, args, { cwd, env, timeout }) {
  return new Promise((done) => {
    const child = spawn(command, args, { cwd, env, detached: process.platform !== "win32" });
    const output = { stdout: [], stderr: [] };
    let size = 0;
    let timedOut = false;
    let error = null;
    let drain = null;
    groups.add(child);
    const limit = setTimeout(() => {
      timedOut = true;
      stopGroup(child);
    }, timeout);
    for (const name of ["stdout", "stderr"]) {
      child[name].on("data", (chunk) => {
        size += chunk.length;
        if (size <= BUFFER_LIMIT) output[name].push(chunk);
        else {
          error = new Error("too much output");
          stopGroup(child);
        }
      });
    }
    child.stdin.on("error", () => {});
    child.stdin.end();
    child.on("error", (err) => {
      error = err;
    });
    child.on("exit", () => {
      stopGroup(child);
      // A process that left the group could hold a pipe open.
      drain = setTimeout(() => {
        child.stdout.destroy();
        child.stderr.destroy();
      }, STOP_WAIT_MS);
    });
    child.on("close", async (status) => {
      clearTimeout(limit);
      clearTimeout(drain);
      if (child.pid) await groupEnded(child.pid);
      groups.delete(child);
      const text = (name) => Buffer.concat(output[name]).toString("utf8");
      done({ status, error, timedOut, stdout: text("stdout"), stderr: text("stderr") });
    });
  });
}

function skillCommitOf(clone, skill) {
  const log = spawnSync("git", ["-C", clone, "log", "-1", "--format=%H", "--", `ravintio-zero/skills/${skill}`], { encoding: "utf8" });
  const touched = log.status === 0 ? log.stdout.trim() : "";
  if (touched) return touched;
  const head = spawnSync("git", ["-C", clone, "rev-parse", "HEAD"], { encoding: "utf8" });
  return head.status === 0 ? head.stdout.trim() : null;
}

// Returns the row items and the skill commit of the clone. The commit is null when the clone has none.
async function runBrief(brief, opts, repoRoot) {
  const dir = join(opts.out, brief.name);
  const clone = join(dir, "repo");
  const fail = (note, skillCommit = null) => ({ score: 0, note, ...EMPTY_ITEMS, skillCommit });
  // An earlier brief must not redirect this one through a link in the output folder.
  const planted = lstatOrNull(dir);
  if ((planted && !planted.isDirectory()) || lstatOrNull(clone)?.isSymbolicLink()) return fail("unsafe output path");
  mkdirSync(dir, { recursive: true });
  const cloned = spawnSync("git", ["clone", "--quiet", "--no-hardlinks", repoRoot, clone], { encoding: "utf8" });
  if (cloned.status !== 0) return fail("clone failed");
  // The commit check stops a ref that names a file path, which checkout would accept as a pathspec.
  const resolved = spawnSync("git", ["-C", clone, "rev-parse", "--verify", "--end-of-options", `${opts.ref}^{commit}`], { encoding: "utf8" });
  const hash = resolved.status === 0 ? resolved.stdout.trim() : "";
  if (!hash) return fail("ref not found");
  const checkout = spawnSync("git", ["-C", clone, "checkout", "--quiet", "--detach", hash], { encoding: "utf8" });
  if (checkout.status !== 0) return fail("ref not found");
  const skillCommit = skillCommitOf(clone, opts.skill);
  const inherited = new Set(buildLogsIn(clone));
  const problem = await prepareClone(clone, opts);
  if (problem) return fail(problem, skillCommit);
  const before = archiveNames(clone);
  const prompt = PREAMBLE + readFileSync(brief.path, "utf8");
  const args = ["-p", prompt, "--output-format", "json", ...(opts.modelGiven ? ["--model", opts.model] : []),
    "--settings", JSON.stringify(BRIEF_SETTINGS), "--strict-mcp-config", "--setting-sources", "project,local", ...opts.claudeArgs];
  const ran = await runGroup(opts.claude, args, { cwd: clone, env: childEnvironment(opts), timeout: opts.timeout * 1000 });
  writeOutput(join(dir, "claude-output.txt"), scrubKeys(`${ran.stdout}${ran.stderr}`));
  if (ran.timedOut) return fail("timed out", skillCommit);
  if (ran.error) return fail("command failed to start", skillCommit);
  if (ran.status !== 0) return fail(`command exited ${ran.status}`, skillCommit);
  const runFolder = findRunFolder(clone, before, inherited);
  if (!runFolder) return fail("no run folder", skillCommit);
  const scored = scoreRun(runFolder);
  if (scored.failed) return fail(scored.note, skillCommit);
  return { ...scored, criteria: readCriteria(runFolder), ...readUsage(ran.stdout || ""), skillCommit };
}

// Checks the keys and loads the client. Each failure refuses with exit 2 before any brief runs.
async function prepareLangfuse(opts) {
  const reporter = await import(pathToFileURL(join(HERE, "eval-langfuse", "index.mjs")).href);
  const missing = reporter.missingKeys(process.env);
  if (missing.length > 0) refuse(`--langfuse needs these environment variables: ${missing.join(", ")}. Set them and run again.`);
  const problem = reporter.baseUrlProblem(process.env);
  if (problem) refuse(problem);
  try {
    return { reporter, client: await reporter.loadClient(process.env, opts.langfuseModule) };
  } catch (err) {
    return refuse(reporter.redact(err.message, process.env));
  }
}

async function main() {
  const opts = parseArgs(process.argv.slice(2));
  // The runner and the command must act on the repo that each git call names.
  for (const name of GIT_LOCATION_NAMES) delete process.env[name];
  if (process.env.CI || process.env.GITHUB_ACTIONS) {
    refuse("the suite runs locally on request and never in CI. It spends paid model calls.");
  }
  const briefDir = resolve(opts.briefs || DEFAULT_BRIEFS);
  const { briefs, skipped } = listBriefs(briefDir);
  if (briefs.length === 0) {
    refuse(skipped > 0
      ? `skipped all ${skipped} briefs in ${briefDir}, because each is a symlink or has an empty or dot name`
      : `no brief files in ${briefDir}`);
  }
  if (skipped > 0) process.stderr.write(`eval-run: skipped ${skipped} brief${skipped === 1 ? "" : "s"} that ${skipped === 1 ? "is a symlink or has" : "are symlinks or have"} an empty or dot name\n`);
  if (!opts.yes) {
    refuse(`${briefs.length} briefs would run. Each brief starts a full pipeline run with paid model calls on your Claude account. Pass --yes to run them.`);
  }
  const langfuse = opts.langfuse ? await prepareLangfuse(opts) : null;
  const top = spawnSync("git", ["rev-parse", "--show-toplevel"], { encoding: "utf8", cwd: opts.repo ? resolve(opts.repo) : process.cwd() });
  const repoRoot = opts.repo ? resolve(opts.repo) : top.stdout.trim();
  if (!repoRoot || (!opts.repo && top.status !== 0)) refuse("run the suite inside a git repo or pass --repo", 1);
  opts.out = resolve(opts.out || join(tmpdir(), `ravintio-eval-${new Date().toISOString().replace(/[:.]/g, "-")}`));
  try {
    mkdirSync(opts.out, { recursive: true });
  } catch (err) {
    refuse(`cannot write ${opts.out}: ${err.message}`, 1);
  }

  // A detached group gets no terminal signal, so the runner passes the stop on.
  for (const signal of ["SIGINT", "SIGTERM", "SIGHUP", "SIGQUIT"]) {
    process.on(signal, () => {
      for (const child of groups) stopGroup(child);
      process.exit(1);
    });
  }
  let skillCommit = null;
  const rows = [];
  for (const brief of briefs) {
    const { skillCommit: commit, ...row } = await runBrief(brief, opts, repoRoot);
    if (skillCommit === null) skillCommit = commit;
    rows.push({ name: brief.name, ...row });
  }
  const table = [
    "| Brief | Score | Result |",
    "|-------|-------|--------|",
    ...rows.map((row) => `| ${row.name} | ${row.score} | ${row.note} |`),
  ].join("\n");
  writeOutput(join(opts.out, "results.md"), `${table}\n`);
  const results = { skill: opts.skill, skillCommit, model: opts.model, ref: opts.ref, briefs: rows };
  writeOutput(join(opts.out, "results.json"), `${JSON.stringify(results, null, 2)}\n`);
  process.stdout.write(`${table}\n\nOutput folder: ${opts.out}\n`);

  if (langfuse) {
    try {
      await langfuse.reporter.reportRun(langfuse.client, { skill: opts.skill, skillCommit: skillCommit || "unknown", model: opts.model, rows });
    } catch (err) {
      process.stderr.write(`eval-run: Langfuse report failed: ${langfuse.reporter.oneLine(err && err.message ? err.message : err, process.env)}\n`);
      process.exitCode = 1;
    }
  }
}

await main();
