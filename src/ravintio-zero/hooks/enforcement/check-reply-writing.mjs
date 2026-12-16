#!/usr/bin/env node
/**
 * Stop hook: reply checks. One check blocks and the writing rules stay advisory.
 *
 * Both checks read the same reply. It is payload.last_assistant_message when
 * that is a string with text. Otherwise the hook reads the transcript once, with
 * no retries. It takes the last assistant message with text after the last user
 * prompt. The cwd is payload.cwd, else process.cwd().
 *
 * Ready check (feature 0000749, ADR-0390). It runs first, and only when
 * RAVINTIO_INITIATIVE_STEP is "1". It reads the whole reply. A Ready claim is
 * the "I-D Advance: Ready:" status in one of two places:
 *
 * - at a line start, after any non-letter characters and an optional "P4 Ship:"
 * - anywhere, when "PR" and a number follow it
 *
 * Spaces and Markdown marks may sit between the words of the status, and case
 * plays no part.
 *
 * A claim runs initiative-ready.mjs --check with the script under the project
 * root. The root is CLAUDE_PROJECT_DIR, else the cwd. The reply passes only on
 * exit 0 with the line "initiative-ready: ready holds PR #{n}". Any other
 * result blocks the stop, and so does an error in the check. A block prints JSON
 * { decision: "block", reason } on stdout. The hook blocks each such stop, also
 * when stop_hook_active is true. The reason is fixed text.
 *
 * A confirmed claim still blocks when it names another PR number (feature
 * 0000900). Each "PR {n}" or "#{n}" after the status on its line must equal the
 * number in the confirmation line.
 *
 * Writing check (feature 0000390, REQ-005, ADR-0285). It checks two rules of the
 * writing standard: sentence-length and blocklist. A reply that opens with a run
 * prefix also gets the rule actor-pronoun (feature 0000521, ADR-0321). That
 * rule flags "I" and "you", because a run reply names each actor by role. A
 * breach prints a short note. The note never blocks a turn.
 *
 * The writing check reads at most 20000 characters. It runs only when
 * <cwd>/.claude/output-styles/ravintio-writing.md exists.
 *
 * Outputs for a writing breach: JSON { systemMessage } on stdout. The message
 * quotes the first 40 characters of up to 3 offending sentences with the rule
 * detail. A clean reply prints nothing. The hook writes no log file.
 *
 * Always exits 0, including for bad JSON. A block travels in the JSON on stdout.
 */

import { spawnSync } from "node:child_process";
import { existsSync, readFileSync } from "node:fs";
import { join } from "node:path";

import { readStdin } from "./read-stdin.mjs";
import { blocksOf, checkText, sentencesOf } from "./prose-rules.mjs";

const MAX_CHARS = 20000;
const MAX_SHOWN = 3;
const QUOTE_LENGTH = 40;
const RULES = new Set(["sentence-length", "blocklist"]);

// Both claim patterns run on replies of any length. The line start pattern leaves
// every line break out of its classes, so one scan never leaves its line. Spaces
// and Markdown marks may sit between the words of the status, and case plays no
// part.
const FILL = "[ \\t\\u00a0*_`~]";
const STATUS = `I-D${FILL}+Advance${FILL}*:${FILL}*Ready${FILL}*:`;
const READY_LINE_RE = new RegExp(
  `^[^\\p{L}\\r\\n\\u2028\\u2029]*(?:P4${FILL}+Ship${FILL}*:[^\\p{L}\\r\\n\\u2028\\u2029]*)?${STATUS}`,
  "imu",
);
const READY_PR_RE = new RegExp(`${STATUS}[^\\p{L}\\d]*PR[^\\p{L}\\d]*\\d`, "iu");
const CONFIRMED_RE = /^initiative-ready: ready holds PR #([1-9]\d{0,6})$/m;
// A claim from its status to the end of the line. The first group reaches a PR
// number that sits on a later line.
const CLAIM_TAIL_RE = new RegExp(`${STATUS}(?:[^\\p{L}\\d]*PR[^\\p{L}\\d]*\\d+)?[^\\r\\n]*`, "giu");
const CLAIMED_PR_RE = /(?:(?<!\p{L})PR[^\p{L}\d]*|#[^\p{L}\d\s]*)(\d+)/giu;
const CHECK_TIMEOUT_MS = 10000;
const BLOCK_REASON =
  "[RAVINTIO] Ready check: this reply claims Ready, but the ready file check did not pass. " +
  "After the closing push is green, run " +
  "`node ravintio-zero/scripts/initiative-ready.mjs --pr {k}`, where {k} is the PR number. " +
  "If you can't, reply with a `Blocked:` line instead.";
const MISMATCH_REASON =
  "[RAVINTIO] Ready check: this reply names a PR number that the ready file does not hold. " +
  "Run `node ravintio-zero/scripts/initiative-ready.mjs --check` and name only that PR on the Ready line. " +
  "If you can't, reply with a `Blocked:` line instead.";

// A run reply opens with hh:mm and a run prefix. The tail "-" guard keeps the
// "I" in a prefix such as "I-C" from counting as a pronoun.
const RUN_REPLY_RE = /^\d{2}:\d{2} (?:P[0-4] |I-[A-E] |Supervise:)/;
const PRONOUN_RE = /(?<![\w-])(?:I|[Yy]ou|[Yy]our|[Yy]ours|[Yy]ourself)(?![\w-])/g;

// Finds "I" and "you" in a run reply. Code and lines that start with ">" are skipped.
function pronounBreaches(reply) {
  if (!RUN_REPLY_RE.test(reply.trimStart())) return [];
  const text = reply
    .split("\n")
    .filter((line) => !/^\s*>/.test(line))
    .join("\n");
  const found = [];
  for (const block of blocksOf(text, { frontMatter: false })) {
    for (const sentence of sentencesOf(block)) {
      for (const m of sentence.text.matchAll(PRONOUN_RE)) {
        found.push({
          rule: "actor-pronoun",
          detail: `"${m[0]}", name the actor by role`,
          sentence: sentence.text,
        });
      }
    }
  }
  return found;
}

function textOf(content) {
  if (typeof content === "string") return content;
  if (Array.isArray(content)) {
    return content
      .filter((b) => b && b.type === "text" && typeof b.text === "string")
      .map((b) => b.text)
      .join("\n");
  }
  return "";
}

function isToolResultOnly(content) {
  return (
    Array.isArray(content) &&
    content.length > 0 &&
    content.every((b) => b && b.type === "tool_result")
  );
}

// Returns the text of the last assistant message that follows the last user
// prompt and has text. Returns null otherwise.
function replyFromTranscript(transcript) {
  const lines = transcript.split("\n");
  for (let i = lines.length - 1; i >= 0; i--) {
    if (!lines[i].trim()) continue;
    let entry;
    try {
      entry = JSON.parse(lines[i]);
    } catch {
      continue;
    }
    const message = entry?.message ?? entry;
    const role = message?.role ?? entry?.type;
    if (role === "user") {
      if (isToolResultOnly(message?.content)) continue;
      return null;
    }
    if (role !== "assistant") continue;
    const text = textOf(message?.content);
    if (text.trim()) return text;
  }
  return null;
}

function replyOf(input) {
  const given = input?.last_assistant_message;
  if (typeof given === "string" && given.trim()) return given;
  const path = input?.transcript_path;
  if (typeof path === "string" && existsSync(path)) {
    return replyFromTranscript(readFileSync(path, "utf-8"));
  }
  return null;
}

// The PR number that the ready check confirms, or null.
function confirmedPr(root) {
  const script = join(root, "ravintio-zero", "scripts", "initiative-ready.mjs");
  const result = spawnSync(process.execPath, [script, "--check"], {
    encoding: "utf-8",
    timeout: CHECK_TIMEOUT_MS,
    killSignal: "SIGKILL",
  });
  const match = result.status === 0 ? CONFIRMED_RE.exec(result.stdout) : null;
  return match ? Number(match[1]) : null;
}

function claimsOtherPr(reply, confirmed) {
  return [...reply.matchAll(CLAIM_TAIL_RE)].some(([tail]) =>
    [...tail.matchAll(CLAIMED_PR_RE)].some((m) => Number(m[1]) !== confirmed),
  );
}

// The block reason for a Ready claim that does not hold, or null. An error also blocks.
function readyBlockReason(reply, root) {
  try {
    if (!READY_LINE_RE.test(reply) && !READY_PR_RE.test(reply)) return null;
    const confirmed = confirmedPr(root);
    if (confirmed === null) return BLOCK_REASON;
    return claimsOtherPr(reply, confirmed) ? MISMATCH_REASON : null;
  } catch {
    return BLOCK_REASON;
  }
}

try {
  const input = JSON.parse(await readStdin());
  const cwd = typeof input?.cwd === "string" && input.cwd ? input.cwd : process.cwd();
  const reply = replyOf(input);
  if (reply === null) process.exit(0);

  const reason =
    process.env.RAVINTIO_INITIATIVE_STEP === "1"
      ? readyBlockReason(reply, process.env.CLAUDE_PROJECT_DIR || cwd)
      : null;
  if (reason !== null) {
    process.stdout.write(JSON.stringify({ decision: "block", reason }));
    process.exit(0);
  }

  if (!existsSync(join(cwd, ".claude", "output-styles", "ravintio-writing.md"))) process.exit(0);

  const checked = reply.slice(0, MAX_CHARS);
  const breaches = [
    ...checkText(checked, { frontMatter: false }).filter((b) => RULES.has(b.rule)),
    ...pronounBreaches(checked),
  ];
  if (breaches.length === 0) process.exit(0);

  const notes = breaches.slice(0, MAX_SHOWN).map((b) => {
    // eslint-disable-next-line no-control-regex
    const quote = b.sentence.replace(/[\x00-\x1f\x7f]/g, " ").slice(0, QUOTE_LENGTH);
    return `"${quote}" (${b.rule}: ${b.detail})`;
  });
  const more = breaches.length > MAX_SHOWN ? ` ${breaches.length - MAX_SHOWN} more not shown.` : "";
  const systemMessage =
    `[RAVINTIO] Reply writing check: ${notes.join(" ")}${more} ` +
    "This note is advisory. See standards/writing-standards.md.";
  process.stdout.write(JSON.stringify({ systemMessage }));
  process.exit(0);
} catch {
  // An error outside the Ready check never blocks a turn.
  process.exit(0);
}
