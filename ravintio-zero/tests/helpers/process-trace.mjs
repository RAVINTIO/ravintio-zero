#!/usr/bin/env node
// Checks that each step of docs/how-zero-works.md traces to one rule anchor.
// Usage: node process-trace.mjs check|record [--doc FILE] [--trace FILE] [--pack DIR]
import fs from "node:fs";
import path from "node:path";
import crypto from "node:crypto";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));

function findRoot(dir) {
  for (let d = dir; d !== path.dirname(d); d = path.dirname(d)) {
    if (fs.existsSync(path.join(d, "product.yml"))) return d;
  }
  return null;
}

function usage(msg) {
  console.error(`process-trace: ${msg}`);
  console.error("usage: process-trace.mjs check|record [--doc FILE] [--trace FILE] [--pack DIR]");
  process.exit(2);
}

const args = process.argv.slice(2);
const mode = args.shift();
if (mode !== "check" && mode !== "record") usage("mode must be check or record");
const opts = {};
while (args.length) {
  const flag = args.shift();
  if (!["--doc", "--trace", "--pack"].includes(flag) || !args.length) usage(`bad argument ${flag}`);
  opts[flag.slice(2)] = args.shift();
}

const root = findRoot(here);
if (!root && !(opts.doc && opts.trace && opts.pack)) usage("cannot find the repo root");
const pack = path.resolve(root ?? ".", opts.pack ?? "ravintio-zero");
const doc = path.resolve(root ?? ".", opts.doc ?? "docs/how-zero-works.md");
const trace = path.resolve(root ? root : ".", opts.trace ?? path.join(path.relative(root ?? ".", pack), "tests/fixtures/how-zero-works-trace.tsv"));
for (const f of [doc, trace]) if (!fs.existsSync(f)) usage(`no such file: ${f}`);

const hash = (s) => crypto.createHash("sha256").update(s).digest("hex").slice(0, 16);
const collapse = (s) => s.replace(/\s+/g, " ").trim();

// Reads the numbered steps of the two lists, keyed "list:number".
function readSteps(file) {
  const text = fs.readFileSync(file, "utf8").replace(/^---\n[\s\S]*?\n---\n/, "");
  const steps = new Map();
  let list = null;
  for (const line of text.split("\n")) {
    const h = line.match(/^## (.*)$/);
    if (h) {
      list = h[1].trim() === "A feature run" ? "run" : h[1].trim() === "An initiative" ? "initiative" : null;
      continue;
    }
    const m = list && line.match(/^(\d+)\. (.*)$/);
    if (m) steps.set(`${list}:${Number(m[1])}`, { list, n: Number(m[1]), text: m[2].trim() });
  }
  return steps;
}

function mdFiles(dir) {
  if (!fs.existsSync(dir)) return [];
  return fs.readdirSync(dir, { withFileTypes: true }).flatMap((e) => {
    const p = path.join(dir, e.name);
    return e.isDirectory() ? mdFiles(p) : e.name.endsWith(".md") ? [p] : [];
  });
}

const files = ["skills", "standards", "templates"].flatMap((d) => mdFiles(path.join(pack, d)));
const marker = "(?:(?:[-*]|[0-9]+[.)])[ \\t]+)?";
const anyAnchor = new RegExp(`^[ \\t]*${marker}<!-- rule: `);

// Mirrors rule_text in helpers/assert.sh. Returns {text} or {error}.
function ruleText(id) {
  const esc = id.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
  const re = new RegExp(`^[ \\t]*${marker}<!-- rule: ${esc} -->`);
  const hits = [];
  for (const f of files) {
    const lines = fs.readFileSync(f, "utf8").split("\n");
    const n = lines.filter((l) => re.test(l)).length;
    if (n) hits.push({ f, lines, n });
  }
  if (hits.length === 0) return { error: "not found" };
  if (hits.length > 1 || hits[0].n > 1) return { error: "found more than once" };
  const { lines } = hits[0];
  const out = [];
  let on = false;
  for (const line of lines) {
    if (!on) {
      const m = line.match(re);
      if (m) {
        on = true;
        const rest = line.slice(m[0].length).replace(/^[ \t]+/, "");
        if (rest !== "") out.push(rest);
      }
      continue;
    }
    if (/^[ \t]*$/.test(line) || /^#+ /.test(line) || anyAnchor.test(line)) break;
    out.push(line);
  }
  return { text: collapse(out.join("\n")) };
}

const steps = readSteps(doc);
const rows = fs.readFileSync(trace, "utf8").split("\n").filter((l) => l.trim() !== "").map((l) => l.split("\t"));
const failures = [];
const seen = new Set();
let recorded = 0;

for (const row of rows) {
  const [list, num, id, stepHash, ruleHash] = row;
  const key = `${list}:${Number(num)}`;
  const label = `${list} step ${Number(num)}`;
  seen.add(key);
  const step = steps.get(key);
  if (!step) {
    failures.push(`${label}: trace row has no doc step`);
    continue;
  }
  const rule = ruleText(id);
  if (rule.error) {
    failures.push(`${label}: anchor ${id} ${rule.error}`);
    continue;
  }
  const newStep = hash(step.text);
  const newRule = hash(rule.text);
  if (mode === "record") {
    row[3] = newStep;
    row[4] = newRule;
    recorded++;
  } else {
    if (newStep !== stepHash) failures.push(`${label}: step changed`);
    if (newRule !== ruleHash) failures.push(`${label}: rule changed`);
  }
}
for (const s of steps.values()) {
  if (!seen.has(`${s.list}:${s.n}`)) failures.push(`${s.list} step ${s.n}: not in the trace`);
}

if (mode === "record") {
  if (failures.length === 0) {
    fs.writeFileSync(trace, rows.map((r) => r.join("\t")).join("\n") + "\n");
    console.log(`process-trace: recorded ${recorded} rows`);
    process.exit(0);
  }
  // record keeps rows it cannot hash, so a failure stops the write
  console.log(failures.join("\n"));
  process.exit(1);
}
if (failures.length) {
  console.log(failures.join("\n"));
  process.exit(1);
}
console.log(`process-trace: ok (${steps.size} steps)`);
