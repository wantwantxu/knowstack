/**
 * Aggressive dedupe for jvm-book packs.
 * Keep at most 1 single + 1 multiple (or 2 total) per knowledgePoint,
 * preferring denser multiple-choice first.
 */
import fs from "fs";
import path from "path";

const MAX_PER_KP = 2;
const packsDir = "assets/question_bank/packs";
const today = "2026-12-10";

function optionFacts(q) {
  return new Set(
    (q.options || []).map((o) => String(o.text || "").trim()).filter(Boolean)
  );
}

function scoreQuestion(q) {
  const facts = optionFacts(q).size;
  const typeBonus =
    q.questionType === "multiple" ? 3 : q.questionType === "single" ? 2 : 1;
  // Prefer earlier, more carefully written items (lower id suffix)
  const num = Number(String(q.id).split("-").pop()) || 999;
  return typeBonus * 100 + facts * 2 - num * 0.01;
}

function selectForKp(list) {
  if (list.length <= MAX_PER_KP) {
    // Still collapse near-identical types: keep best per questionType
    const bestByType = new Map();
    for (const q of list) {
      const prev = bestByType.get(q.questionType);
      if (!prev || scoreQuestion(q) > scoreQuestion(prev)) {
        bestByType.set(q.questionType, q);
      }
    }
    const picked = [...bestByType.values()];
    picked.sort((a, b) => scoreQuestion(b) - scoreQuestion(a));
    return picked.slice(0, MAX_PER_KP).sort((a, b) =>
      String(a.id).localeCompare(String(b.id))
    );
  }

  const sorted = [...list].sort((a, b) => scoreQuestion(b) - scoreQuestion(a));
  const selected = [];
  const usedTypes = new Set();

  // First pass: one best per type
  for (const q of sorted) {
    if (selected.length >= MAX_PER_KP) break;
    if (usedTypes.has(q.questionType)) continue;
    selected.push(q);
    usedTypes.add(q.questionType);
  }
  // Second pass if still short
  for (const q of sorted) {
    if (selected.length >= MAX_PER_KP) break;
    if (selected.includes(q)) continue;
    selected.push(q);
  }

  selected.sort((a, b) => String(a.id).localeCompare(String(b.id)));
  return selected;
}

const summary = [];
for (const file of fs
  .readdirSync(packsDir)
  .filter((f) => f.startsWith("jvm-book-"))
  .sort()) {
  const full = path.join(packsDir, file);
  const pack = JSON.parse(fs.readFileSync(full, "utf8"));
  const before = pack.questions.length;
  const byKp = new Map();
  for (const q of pack.questions) {
    const kp = q.knowledgePoint || "__none__";
    if (!byKp.has(kp)) byKp.set(kp, []);
    byKp.get(kp).push(q);
  }
  const kept = [];
  for (const [, list] of byKp) kept.push(...selectForKp(list));
  kept.sort((a, b) => String(a.id).localeCompare(String(b.id)));
  pack.questions = kept;
  pack.version = (pack.version || 1) + 1;
  pack.updatedAt = today;
  fs.writeFileSync(full, JSON.stringify(pack, null, 2) + "\n", "utf8");
  summary.push({
    file,
    before,
    after: kept.length,
    dropped: before - kept.length,
    version: pack.version,
  });
}

console.table(summary);
console.log(
  "TOTAL",
  summary.reduce((s, x) => s + x.before, 0),
  "->",
  summary.reduce((s, x) => s + x.after, 0)
);

const manifestPath = "assets/question_bank/manifest.json";
const manifest = JSON.parse(fs.readFileSync(manifestPath, "utf8"));
const byFile = Object.fromEntries(summary.map((s) => [s.file, s]));
for (const p of manifest.packs) {
  const name = path.basename(p.file);
  if (byFile[name]) {
    p.version = byFile[name].version;
    p.questionCount = byFile[name].after;
    p.updatedAt = today;
  }
}
manifest.generatedAt = today;
fs.writeFileSync(manifestPath, JSON.stringify(manifest, null, 2) + "\n", "utf8");
console.log("manifest updated");
