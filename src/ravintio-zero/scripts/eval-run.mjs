#!/usr/bin/env node
/**
 * eval-run.mjs - run fixed briefs through the pipeline and print a score per brief (0000642 ADR-0372).
 *
 * Usage: node eval-run.mjs --yes [--briefs dir] [--out dir] [--repo dir]
 *                          [--claude command] [--claude-args "args"] [--timeout seconds]
 *
 * Each brief file in the briefs folder gets a fresh clone of the repo at HEAD in
 * {out}/{brief}/repo. The runner runs `claude -p {prompt}` there, finds the run folder
 * the clone holds afterwards, and scores it from the output of workflow-metrics.mjs:
 * 100 minus 20 for each breach, with a floor of 0. A failed run scores 0. A run fails when
 * the command exits non-zero or times out, or when no run folder with a build-log.md exists.
 *
 * The suite runs locally on request and never in CI. The runner reads and writes no credential.
 * It passes the environment through unchanged, so the command uses the maintainer's own login.
 *
 * Exit codes:
 *   0 - every brief got a score, a failed run included
 *   1 - the runner could not clone, read the briefs, or write the output folder
 *   2 - refusal: CI environment, no --yes, no briefs, or a usage error
 *
 * Node.js built-ins only.
 */

import { spawnSync } from "node:child_process";
import { existsSync, mkdirSync, readdirSync, readFileSync, statSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const HERE = dirname(fileURLToPath(import.meta.url));
const METRICS = join(HERE, "workflow-metrics.mjs");
const DEFAULT_BRIEFS = join(HERE, "..", "evals", "briefs");
const PENALTY = 20;
const DEFAULT_TIMEOUT_SECONDS = 3600;

const PREAMBLE =
  "Run the RAVINTIO pipeline autonomously from P0 to P4 for the feature brief below. " +
  "Choose autonomous run mode and ship the change. Do not stop to ask the human.\n\n";

function refuse(message, code = 2) {
  process.stderr.write(`eval-run: ${message}\n`);
  process.exit(code);
}

function parseArgs(argv) {
  const opts = { yes: false, claude: "claude", claudeArgs: [], timeout: DEFAULT_TIMEOUT_SECONDS };
  const valueFlags = ["--briefs", "--out", "--repo", "--claude", "--claude-args", "--timeout"];
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (arg === "--yes") {
      opts.yes = true;
    } else if (valueFlags.includes(arg)) {
      const value = argv[++i];
      if (value === undefined) refuse(`${arg} needs a value`);
      if (arg === "--claude-args") opts.claudeArgs = value.split(/\s+/).filter(Boolean);
      else if (arg === "--timeout") opts.timeout = Number(value);
      else opts[arg.slice(2)] = value;
    } else {
      refuse(`unknown argument ${arg}`);
    }
  }
  if (!Number.isFinite(opts.timeout) || opts.timeout <= 0) refuse("--timeout needs a positive number of seconds");
  return opts;
}

export function scoreFromBreaches(breaches) {
  return Math.max(0, 100 - PENALTY * breaches);
}

function listBriefs(dir) {
  if (!existsSync(dir)) refuse(`briefs folder not found: ${dir}`);
  return readdirSync(dir)
    .filter((name) => name.endsWith(".md"))
    .sort()
    .map((name) => ({ name: name.replace(/\.md$/, ""), path: join(dir, name) }));
}

function archiveNames(repo) {
  const dir = join(repo, "plan", "_archive");
  return existsSync(dir) ? readdirSync(dir) : [];
}

// The run folder is a new plan/_archive/{run} that holds a build-log.md, else plan/current.
function findRunFolder(repo, before) {
  const archive = join(repo, "plan", "_archive");
  const fresh = archiveNames(repo)
    .filter((name) => !before.includes(name))
    .map((name) => join(archive, name))
    .filter((dir) => existsSync(join(dir, "build-log.md")))
    .sort((a, b) => statSync(b).mtimeMs - statSync(a).mtimeMs);
  if (fresh.length > 0) return fresh[0];
  const current = join(repo, "plan", "current");
  return existsSync(join(current, "build-log.md")) ? current : null;
}

function scoreRun(runFolder) {
  const result = spawnSync(process.execPath, [METRICS, runFolder], { encoding: "utf8" });
  if (result.status !== 0) return { score: 0, note: "metrics unreadable" };
  const match = /Breaches: (\d+)\./.exec(result.stdout);
  if (!match) return { score: 0, note: "no Breaches line" };
  const breaches = Number(match[1]);
  return { score: scoreFromBreaches(breaches), note: breaches === 0 ? "ok" : `${breaches} breach${breaches === 1 ? "" : "es"}` };
}

function runBrief(brief, opts, repoRoot) {
  const dir = join(opts.out, brief.name);
  const clone = join(dir, "repo");
  mkdirSync(dir, { recursive: true });
  const cloned = spawnSync("git", ["clone", "--quiet", repoRoot, clone], { encoding: "utf8" });
  if (cloned.status !== 0) return { score: 0, note: "clone failed" };
  const before = archiveNames(clone);
  const prompt = PREAMBLE + readFileSync(brief.path, "utf8");
  const ran = spawnSync(opts.claude, ["-p", prompt, ...opts.claudeArgs], {
    cwd: clone,
    encoding: "utf8",
    timeout: opts.timeout * 1000,
    maxBuffer: 256 * 1024 * 1024,
  });
  writeFileSync(join(dir, "claude-output.txt"), `${ran.stdout || ""}${ran.stderr || ""}`);
  if (ran.error) return { score: 0, note: ran.error.code === "ETIMEDOUT" ? "timed out" : "command failed to start" };
  if (ran.status !== 0) return { score: 0, note: `command exited ${ran.status}` };
  const runFolder = findRunFolder(clone, before);
  if (!runFolder) return { score: 0, note: "no run folder" };
  return scoreRun(runFolder);
}

function main() {
  const opts = parseArgs(process.argv.slice(2));
  if (process.env.CI || process.env.GITHUB_ACTIONS) {
    refuse("the suite runs locally on request and never in CI. It spends paid model calls.");
  }
  const briefDir = resolve(opts.briefs || DEFAULT_BRIEFS);
  const briefs = listBriefs(briefDir);
  if (briefs.length === 0) refuse(`no brief files in ${briefDir}`);
  if (!opts.yes) {
    refuse(`${briefs.length} briefs would run. Each brief starts a full pipeline run with paid model calls on your Claude account. Pass --yes to run them.`);
  }
  const top = spawnSync("git", ["rev-parse", "--show-toplevel"], { encoding: "utf8", cwd: opts.repo ? resolve(opts.repo) : process.cwd() });
  const repoRoot = opts.repo ? resolve(opts.repo) : top.stdout.trim();
  if (!repoRoot || (!opts.repo && top.status !== 0)) refuse("run the suite inside a git repo or pass --repo", 1);
  opts.out = resolve(opts.out || join(tmpdir(), `ravintio-eval-${new Date().toISOString().replace(/[:.]/g, "-")}`));
  try {
    mkdirSync(opts.out, { recursive: true });
  } catch (err) {
    refuse(`cannot write ${opts.out}: ${err.message}`, 1);
  }

  const rows = briefs.map((brief) => ({ name: brief.name, ...runBrief(brief, opts, repoRoot) }));
  const table = [
    "| Brief | Score | Result |",
    "|-------|-------|--------|",
    ...rows.map((row) => `| ${row.name} | ${row.score} | ${row.note} |`),
  ].join("\n");
  writeFileSync(join(opts.out, "results.md"), `${table}\n`);
  process.stdout.write(`${table}\n\nOutput folder: ${opts.out}\n`);
}

main();
