#!/usr/bin/env node
/**
 * Validate the MoveKit metadata-only exercise database repository.
 * Checks JSON structure, derived metadata fields, CSV row parity, muscle/equipment slices,
 * crosswalk JSONs, 12-language i18n pack, HTML apps, zero raw media files,
 * license/attribution files, and zero em/en dashes across prose, HTML, scripts, and data.
 */

import { existsSync, readdirSync, readFileSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const FORBIDDEN_MEDIA_EXT = /\.(?:mp4|mov|webm|gif|webp|png|jpe?g|avif)$/i;
const REQUIRED_FIELDS = [
  "id",
  "slug",
  "name",
  "aliases",
  "primaryMuscles",
  "secondaryMuscles",
  "equipment",
  "implementsNeeded",
  "movementPattern",
  "difficulty",
  "durationSeconds",
  "met",
  "mechanic",
  "forceType",
  "isUnilateral",
  "packs",
  "url",
  "poster",
  "preview",
];
const VALID_MECHANICS = new Set(["compound", "isolation", null]);
const VALID_FORCE_TYPES = new Set(["push", "pull", "static", "hinge", "other"]);
const VALID_CONFIDENCE = new Set(["exact", "alias", "close"]);
const EXPECTED_LOCALES = ["pt-BR", "es", "de", "fr", "it", "tr", "pl", "ko", "ja", "hi", "ar", "zh-CN"];

const problems = [];
const fail = (msg) => problems.push(msg);

// US list prices follow the store's pack file: MoveKit's sync rewrites every price marker
// from it. A marker is an HTML comment pair named movekit:price-starter, -home, -gym,
// -complete or -clip around the bare amount, with the currency sign typed in front of it.
// A price typed outside a marker would stay behind on the next price change, so it fails
// here. So does a marker in a file the sync does not rewrite (it rewrites PRICE_FILES only).
const PRICE_KEYS = new Set(["price-starter", "price-home", "price-gym", "price-complete", "price-clip"]);
const PRICE_FILES = new Set(["README.md", "ATTRIBUTION.md", "index.html", "setup.html"]);
const PRICE_AMOUNT = String.raw`\d{1,3}(?:,\d{3})*(?:\.\d{2})?`;
const PRICE_PAIR_SOURCE = `<!-- movekit:(price-[a-z0-9-]+) -->(${PRICE_AMOUNT})<!-- /movekit:\\1 -->`;
const TYPED_PRICE_RE = /US\\?\$\s?(?!0(?!\d|[.,]\d))\d/;
const priceSeen = new Map();
const withoutPriceMarkers = (text) => text.replace(new RegExp(PRICE_PAIR_SOURCE, "g"), (pair) => pair.replace(/[^\n]/g, ""));

function checkPrices(rel, text) {
  text.split("\n").forEach((line, i) => {
    if (TYPED_PRICE_RE.test(line)) {
      fail(`${rel}:${i + 1} has a US$ price typed outside a <!-- movekit:price-* --> sync marker`);
    }
  });
  const markers = [...text.matchAll(/<!-- \/?movekit:(price-[a-z0-9-]+) -->/g)];
  const pairs = [...text.matchAll(new RegExp(PRICE_PAIR_SOURCE, "g"))];
  if (markers.length !== pairs.length * 2) {
    fail(`${rel} has a broken movekit:price marker: each pair must wrap one bare amount such as 199 or 4.99`);
  }
  if (markers.length > 0 && !PRICE_FILES.has(rel)) {
    fail(`${rel} has a price marker, but the sync only rewrites ${[...PRICE_FILES].join(", ")}`);
  }
  for (const key of new Set(markers.map((m) => m[1]))) {
    if (!PRICE_KEYS.has(key)) fail(`${rel} has an unknown price marker movekit:${key}`);
  }
  for (const [, key, amount] of pairs) {
    const first = priceSeen.get(key);
    if (!first) priceSeen.set(key, { amount, rel });
    else if (first.amount !== amount) {
      fail(`${rel} gives movekit:${key} as ${amount} but ${first.rel} gives ${first.amount}`);
    }
  }
}

// 1. Ensure no raw media files are committed and no em/en dashes exist in repo files
function walk(dir) {
  for (const entry of readdirSync(dir, { withFileTypes: true })) {
    if (entry.name === ".git" || entry.name === "node_modules") continue;
    const full = path.join(dir, entry.name);
    const rel = path.relative(ROOT, full);
    if (entry.isDirectory()) {
      walk(full);
      continue;
    }
    if (FORBIDDEN_MEDIA_EXT.test(entry.name) && rel !== "phone-icon.png") {
      fail(`Forbidden binary media file committed: ${rel}`);
    }
    if (
      /\.(?:md|mjs|js|json|ya?ml|html|css)$/.test(entry.name) ||
      ["LICENSE-CODE", "NOTICE", ".gitattributes"].includes(entry.name)
    ) {
      const text = readFileSync(full, "utf8");
      if (/[\u2013\u2014]/.test(text)) {
        fail(`Em or en dash found in ${rel}`);
      }
      // Catalogue data is not page copy: the daily data sync must never stop on this rule.
      if (rel.split(path.sep)[0] !== "data") checkPrices(rel, text);
    }
  }
}
walk(ROOT);

// 2. Verify required license, config, HTML, crosswalk, i18n & schema files
const requiredFiles = [
  "LICENSE",
  "LICENSE-CODE",
  "NOTICE",
  "ATTRIBUTION.md",
  "README.md",
  "context7.json",
  ".gitattributes",
  "index.html",
  "setup.html",
  "schema/exercise.schema.json",
  "data/exercises.json",
  "data/exercises.csv",
  "data/taxonomies.json",
  "data/crosswalk-free-exercise-db.json",
  "data/crosswalk-exercisedb.json",
  "data/i18n/index.json",
];
for (const req of requiredFiles) {
  if (!existsSync(path.join(ROOT, req))) fail(`Missing required file: ${req}`);
}

// Verify .gitattributes locks scripts/*.mjs as linguist-vendored
if (existsSync(path.join(ROOT, ".gitattributes"))) {
  const ga = readFileSync(path.join(ROOT, ".gitattributes"), "utf8");
  if (!ga.includes("scripts/*.mjs linguist-vendored")) {
    fail(".gitattributes missing scripts/*.mjs linguist-vendored rule");
  }
}

// Verify context7.json is valid JSON
if (existsSync(path.join(ROOT, "context7.json"))) {
  try {
    const c7 = JSON.parse(readFileSync(path.join(ROOT, "context7.json"), "utf8"));
    if (!c7.projectTitle) fail("context7.json missing projectTitle");
  } catch (err) {
    fail(`Invalid JSON in context7.json: ${err.message}`);
  }
}

// Verify index.html enforces lazy video guardrails
if (existsSync(path.join(ROOT, "index.html"))) {
  const indexHtml = readFileSync(path.join(ROOT, "index.html"), "utf8");
  if (!indexHtml.includes("IntersectionObserver")) {
    fail("index.html missing IntersectionObserver video egress guardrail");
  }
  if (!indexHtml.includes('loading="lazy"') && !indexHtml.includes('img.loading = "lazy"')) {
    fail("index.html missing lazy loading on poster images");
  }
}

// 3. Validate exercises.json
const db = JSON.parse(readFileSync(path.join(ROOT, "data/exercises.json"), "utf8"));
if (!Array.isArray(db.exercises) || db.exercises.length < 500) {
  fail(`Expected at least 500 exercises, found ${db.exercises?.length ?? 0}`);
}
if (db.count !== db.exercises.length) {
  fail(`count (${db.count}) !== exercises.length (${db.exercises.length})`);
}
const seenSlugs = new Set();
const seenIds = new Set();
for (const ex of db.exercises) {
  for (const field of REQUIRED_FIELDS) {
    if (!(field in ex)) fail(`Exercise ${ex.slug ?? ex.id} missing field "${field}"`);
  }
  if (typeof ex.met !== "number" || Number.isNaN(ex.met) || ex.met < 1 || ex.met > 15) {
    fail(`Invalid met on ${ex.slug}: ${ex.met}`);
  }
  if (!VALID_MECHANICS.has(ex.mechanic)) {
    fail(`Invalid mechanic on ${ex.slug}: ${ex.mechanic}`);
  }
  if (!VALID_FORCE_TYPES.has(ex.forceType)) {
    fail(`Invalid forceType on ${ex.slug}: ${ex.forceType}`);
  }
  if (typeof ex.isUnilateral !== "boolean") {
    fail(`Invalid isUnilateral on ${ex.slug}: ${ex.isUnilateral}`);
  }
  if (seenSlugs.has(ex.slug)) fail(`Duplicate slug: ${ex.slug}`);
  if (seenIds.has(ex.id)) fail(`Duplicate id: ${ex.id}`);
  seenSlugs.add(ex.slug);
  seenIds.add(ex.id);
}

// 4. Validate CSV line count matches exercises + header
const csvLines = readFileSync(path.join(ROOT, "data/exercises.csv"), "utf8").trimEnd().split("\n");
if (csvLines.length !== db.exercises.length + 1) {
  fail(`CSV row mismatch: expected ${db.exercises.length + 1} lines, got ${csvLines.length}`);
}

// 5. Validate taxonomies & slice files
const tax = JSON.parse(readFileSync(path.join(ROOT, "data/taxonomies.json"), "utf8"));
if (tax.count !== db.exercises.length) fail("taxonomies.json count mismatch");
const expectedMuscles = new Set(tax.muscles.map((m) => m.name));
const expectedEquipment = new Set(tax.equipment.map((e) => e.name));
const expectedPatterns = new Set(tax.patterns.map((p) => p.name));
const expectedDifficulties = new Set(tax.difficulties.map((d) => d.name));

for (const group of [tax.muscles, tax.equipment]) {
  for (const entry of group) {
    const filePath = path.join(ROOT, entry.path);
    if (!existsSync(filePath)) {
      fail(`Missing taxonomy slice file: ${entry.path}`);
      continue;
    }
    const slice = JSON.parse(readFileSync(filePath, "utf8"));
    if (slice.count !== entry.count || slice.exercises.length !== entry.count) {
      fail(`Slice count mismatch in ${entry.path}`);
    }
  }
}

// 6. Validate crosswalk JSONs
for (const cwRel of ["data/crosswalk-free-exercise-db.json", "data/crosswalk-exercisedb.json"]) {
  const full = path.join(ROOT, cwRel);
  if (!existsSync(full)) continue;
  const cw = JSON.parse(readFileSync(full, "utf8"));
  const entries = Object.entries(cw.byLegacyId ?? {});
  if (entries.length < 150) {
    fail(`${cwRel} has too few mapped entries: ${entries.length}`);
  }
  if (cw.matchedLegacyIds !== entries.length) {
    fail(`${cwRel} matchedLegacyIds (${cw.matchedLegacyIds}) !== byLegacyId length (${entries.length})`);
  }
  for (const [legacyId, rec] of entries) {
    if (!VALID_CONFIDENCE.has(rec.confidence)) {
      fail(`${cwRel} invalid confidence on ${legacyId}: ${rec.confidence}`);
    }
    if (!rec.movekitId || !rec.movekitSlug) {
      fail(`${cwRel} missing movekitId/movekitSlug on ${legacyId}`);
    }
    if (db.exercises.length >= 650 && !seenSlugs.has(rec.movekitSlug)) {
      fail(`${cwRel} references unknown movekitSlug ${rec.movekitSlug} for ${legacyId}`);
    }
  }
}

// 7. Validate 12-language i18n pack & index.json (growth-safe: warn on newly added untranslated slugs)
const warnings = [];
const i18nIndexPath = path.join(ROOT, "data/i18n/index.json");
if (existsSync(i18nIndexPath)) {
  const manifest = JSON.parse(readFileSync(i18nIndexPath, "utf8"));
  if (!Array.isArray(manifest.locales) || manifest.locales.length !== EXPECTED_LOCALES.length) {
    fail(`data/i18n/index.json must list ${EXPECTED_LOCALES.length} locales, found ${manifest.locales?.length ?? 0}`);
  }
  if (manifest.totalExercises !== undefined && manifest.totalExercises !== db.exercises.length) {
    fail(`data/i18n/index.json totalExercises (${manifest.totalExercises}) !== exercises.length (${db.exercises.length})`);
  }
  const manifestByLocale = new Map((manifest.locales ?? []).map((entry) => [entry.locale, entry]));

  for (const locale of EXPECTED_LOCALES) {
    const locFile = path.join(ROOT, "data/i18n", `${locale}.json`);
    if (!existsSync(locFile)) {
      fail(`Missing i18n locale file: data/i18n/${locale}.json`);
      continue;
    }
    const loc = JSON.parse(readFileSync(locFile, "utf8"));
    if (loc.locale !== locale) fail(`Locale mismatch in data/i18n/${locale}.json: ${loc.locale}`);
    if (locale === "ar" && loc.rtl !== true) fail("data/i18n/ar.json must have rtl: true");
    if (locale !== "ar" && loc.rtl !== false) fail(`data/i18n/${locale}.json must have rtl: false`);

    for (const m of expectedMuscles) {
      if (!loc.muscles?.[m]) fail(`data/i18n/${locale}.json missing muscle label "${m}"`);
    }
    for (const eq of expectedEquipment) {
      if (!loc.equipment?.[eq]) fail(`data/i18n/${locale}.json missing equipment label "${eq}"`);
    }
    for (const pat of expectedPatterns) {
      if (!loc.movementPatterns?.[pat]) fail(`data/i18n/${locale}.json missing movementPattern "${pat}"`);
    }
    for (const diff of expectedDifficulties) {
      if (!loc.difficulties?.[diff]) fail(`data/i18n/${locale}.json missing difficulty "${diff}"`);
    }

    const exMap = loc.exercises ?? {};
    let invalidEntries = 0;
    let orphanEntries = 0;
    for (const [slug, item] of Object.entries(exMap)) {
      if (
        !item ||
        typeof item.name !== "string" ||
        !item.name.trim() ||
        typeof item.description !== "string" ||
        !item.description.trim()
      ) {
        invalidEntries += 1;
      }
      if (db.exercises.length >= 500 && !seenSlugs.has(slug)) {
        orphanEntries += 1;
      }
    }
    if (invalidEntries > 0) {
      fail(`data/i18n/${locale}.json has ${invalidEntries} translated exercise entry/entries with missing or empty name/description`);
    }
    if (orphanEntries > 0) {
      fail(`data/i18n/${locale}.json has ${orphanEntries} orphaned slug(s) no longer in data/exercises.json (run sync-from-catalog.mjs)`);
    }

    let translatedCount = 0;
    for (const slug of seenSlugs) {
      const item = exMap[slug];
      if (
        item &&
        typeof item.name === "string" &&
        item.name.trim() &&
        typeof item.description === "string" &&
        item.description.trim()
      ) {
        translatedCount += 1;
      }
    }
    const missingCount = seenSlugs.size - translatedCount;
    const coverageRatio = seenSlugs.size > 0 ? translatedCount / seenSlugs.size : 0;

    if (coverageRatio < 0.9 && translatedCount < 500) {
      fail(
        `data/i18n/${locale}.json coverage too low: ${translatedCount}/${seenSlugs.size} (${(coverageRatio * 100).toFixed(1)}%, need >= 90% or >= 500 entries)`,
      );
    }
    if (missingCount > 0) {
      warnings.push(
        `Warning: data/i18n/${locale}.json has ${missingCount} untranslated catalog slug(s) (${translatedCount}/${seenSlugs.size}, ${(coverageRatio * 100).toFixed(1)}%) awaiting next translation batch`,
      );
    }

    const mEntry = manifestByLocale.get(locale);
    if (!mEntry) {
      fail(`data/i18n/index.json missing entry for locale "${locale}"`);
    } else if (mEntry.coverage) {
      if (mEntry.coverage.translatedExercises !== translatedCount) {
        fail(
          `data/i18n/index.json ${locale} translatedExercises (${mEntry.coverage.translatedExercises}) !== actual (${translatedCount})`,
        );
      }
      if (mEntry.coverage.totalExercises !== seenSlugs.size) {
        fail(
          `data/i18n/index.json ${locale} totalExercises (${mEntry.coverage.totalExercises}) !== catalog (${seenSlugs.size})`,
        );
      }
      if (mEntry.coverage.untranslatedCount !== missingCount) {
        fail(
          `data/i18n/index.json ${locale} untranslatedCount (${mEntry.coverage.untranslatedCount}) !== actual (${missingCount})`,
        );
      }
    }
  }
}

// 8. Permanent regression guards: CommonMark Type-2 HTML blocks + zero unmarked hardcoded counts
const readmePath = path.join(ROOT, "README.md");
if (existsSync(readmePath)) {
  const readmeText = readFileSync(readmePath, "utf8");
  const lines = readmeText.split("\n");
  let inFence = false;

  for (let i = 0; i < lines.length; i += 1) {
    const line = lines[i];
    const trimmed = line.trim();
    if (/^(?:```|~~~)/.test(trimmed)) {
      inFence = !inFence;
      continue;
    }
    if (inFence) continue;

    if (trimmed.startsWith("<!--")) {
      // Guard A: A line starting with <!-- triggers CommonMark Type-2 HTML block and breaks inline Markdown
      const outsideComments = trimmed.replace(/<!--[\s\S]*?-->/g, "").trim();
      if (outsideComments.length > 0) {
        fail(
          `README.md:${i + 1} starts a Markdown block with <!-- followed by inline text/Markdown (triggers CommonMark Type-2 HTML block)`,
        );
      }

      // Guard B: A comment line followed directly (no blank line) by Markdown syntax breaks CommonMark rendering
      const nextLine = i + 1 < lines.length ? lines[i + 1] : "";
      const nextTrimmed = nextLine.trim();
      if (
        nextTrimmed.length > 0 &&
        (/\*\*|`/.test(nextTrimmed) || /^(?:\|\s|-\s|\*\s|#|>|\d+\.\s)/.test(nextTrimmed))
      ) {
        fail(
          `README.md:${i + 1} has <!-- comment directly followed by Markdown syntax on line ${i + 2} with no blank line`,
        );
      }

      if (/^<!-- movekit:[a-z0-9-]+:start -->$/.test(trimmed) && nextTrimmed.length > 0) {
        fail(`README.md:${i + 1} block start marker must be followed by a blank line`);
      }
      if (/^<!-- movekit:[a-z0-9-]+:end -->$/.test(trimmed) && i > 0 && lines[i - 1].trim().length > 0) {
        fail(`README.md:${i + 1} block end marker must be preceded by a blank line`);
      }
    }
  }

  // Verify auto-synced markers and shields badge match current db.exercises.length
  const countStr = String(db.exercises.length);
  const inlineCountMatches = [...readmeText.matchAll(/<!-- movekit:count -->(\d+)<!-- \/movekit:count -->/g)];
  if (inlineCountMatches.length === 0) {
    fail("README.md has no <!-- movekit:count --> inline sync markers");
  }
  for (const m of inlineCountMatches) {
    if (m[1] !== countStr) {
      fail(`README.md has stale <!-- movekit:count --> value ${m[1]} (expected ${countStr})`);
    }
  }

  const badgeMatches = [
    ...readmeText.matchAll(/https:\/\/img\.shields\.io\/badge\/(\d+)-Exercises-[^"]*"\s+alt="(\d+) Exercises"/g),
  ];
  if (badgeMatches.length === 0) {
    fail("README.md is missing auto-synced Exercises shields.io badge");
  }
  for (const m of badgeMatches) {
    if (m[1] !== countStr || m[2] !== countStr) {
      fail(`README.md Exercises shields.io badge is stale (${m[1]} / ${m[2]}, expected ${countStr})`);
    }
  }

  for (const key of ["i18n-table", "muscles-table", "equipment-list"]) {
    if (!readmeText.includes(`<!-- movekit:${key}:start -->`) || !readmeText.includes(`<!-- movekit:${key}:end -->`)) {
      fail(`README.md is missing <!-- movekit:${key}:start/end --> block markers`);
    }
  }

  // Guard 2: Zero unmarked occurrences of String(db.exercises.length) in README.md, index.html, setup.html, context7.json
  const countRe = new RegExp(`(?<!\\d)${countStr}(?!\\d)`);
  const strippedReadme = readmeText
    .replace(/<!-- movekit:[a-z0-9-]+:start -->[\s\S]*?<!-- movekit:[a-z0-9-]+:end -->/g, (block) =>
      block.replace(/[^\n]/g, ""),
    )
    .replace(/<!-- movekit:count -->\d+<!-- \/movekit:count -->/g, "")
    .replace(new RegExp(PRICE_PAIR_SOURCE, "g"), "")
    .replace(/https:\/\/img\.shields\.io\/badge\/\d+-Exercises-[^"]*"\s+alt="\d+ Exercises"/g, "");

  const strippedLines = strippedReadme.split("\n");
  for (let i = 0; i < strippedLines.length; i += 1) {
    if (countRe.test(strippedLines[i])) {
      fail(`README.md:${i + 1} contains unmarked exercise count ${countStr} outside sync markers/badge`);
    }
  }

  // In a page, the count only matters where a visitor would read it: in text between tags,
  // or beside the word "exercises" inside a script string. Styles and script numbers
  // (font-weight: 700, a 767px breakpoint, a 720 ms timer) are not exercise counts, and
  // matching them would stop the sync the day the catalogue reaches one of those numbers.
  const blank = (block) => block.replace(/[^\n]/g, "");
  // In page text the count must stand alone: not inside a character code (&#1575;) or a unit (1080p).
  const pageCountRe = new RegExp(`(?<![\\d#])${countStr}(?!\\w)`);
  const countNearExercisesRe = new RegExp(`(?<!\\d)${countStr}(?!\\d)[^\\n]{0,24}\\bexercises?\\b`, "i");
  for (const rel of ["index.html", "setup.html", "context7.json"]) {
    const full = path.join(ROOT, rel);
    if (!existsSync(full)) continue;
    // A list price is not an exercise count, even on the day the two numbers are equal.
    const raw = withoutPriceMarkers(readFileSync(full, "utf8"));
    const isHtml = rel.endsWith(".html");
    const visible = isHtml
      ? raw
          .replace(/<style\b[\s\S]*?<\/style>/gi, blank)
          .replace(/<script\b[\s\S]*?<\/script>/gi, blank)
          .replace(/<[^>]*>/g, blank)
      : raw;
    const visibleLines = visible.split("\n");
    const rawLines = raw.split("\n");
    for (let i = 0; i < rawLines.length; i += 1) {
      if ((isHtml ? pageCountRe : countRe).test(visibleLines[i] ?? "") || (isHtml && countNearExercisesRe.test(rawLines[i]))) {
        fail(`${rel}:${i + 1} contains hardcoded exercise count ${countStr}`);
      }
    }
  }
}

for (const w of warnings) {
  console.warn(w);
}

if (problems.length > 0) {
  console.error(problems.join("\n"));
  process.exit(1);
}
console.log(
  `Validated movekit-dev/exercise-database: ${db.exercises.length} exercises, ${tax.muscles.length} muscles, ${tax.equipment.length} equipment slices, 2 crosswalks, ${EXPECTED_LOCALES.length} i18n locales, 0 media binaries, 0 em/en dashes, 0 CommonMark HTML block bugs, 0 unmarked counts.`,
);
