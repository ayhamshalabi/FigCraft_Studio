#!/usr/bin/env node
// Maintainer-only reproducible builder for FigCraft Studio offline icon packs.
// Zero third-party dependencies: uses Node built-ins + `npm pack` (or --stage-dir) + system `tar`.
// Bundles ONLY free MIT/ISC icon packs (Phosphor, Tabler, Lucide, Hugeicons Free Stroke Rounded).
// Hard-rejects any Pro or Wensity packages.

import { execFileSync } from "node:child_process";
import crypto from "node:crypto";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { pathToFileURL } from "node:url";
import zlib from "node:zlib";

const PLUGIN_ROOT = path.resolve(path.dirname(new URL(import.meta.url).pathname.replace(/^\/([A-Za-z]:)/, "$1")), "..");
const OUT_ROOT = path.join(PLUGIN_ROOT, "assets", "icons");

const PACK_SPECS = [
  {
    id: "phosphor",
    name: "Phosphor Icons",
    npmPackage: "@phosphor-icons/core",
    version: "2.1.1",
    integrity: "sha512-v4ARvrip4qBCImOE5rmPUylOEK4iiED9ZyKjcvzuezqMaiRASCHKcRIuvvxL/twvLpkfnEODCOJp5dM4eZilxQ==",
    tarball: "phosphor-icons-core-2.1.1.tgz",
    expectedLicense: "MIT",
    licenseFile: "PHOSPHOR_LICENSE",
    archiveFile: "phosphor.tar.gz",
    indexFile: "phosphor.tsv",
    variants: ["regular", "thin", "light", "bold", "fill", "duotone"],
    defaultVariant: "regular",
    viewBox: "0 0 256 256",
    paintMode: "fill",
    homepage: "https://phosphoricons.com",
    repository: "https://github.com/phosphor-icons/core",
  },
  {
    id: "tabler",
    name: "Tabler Icons",
    npmPackage: "@tabler/icons",
    version: "3.62.0",
    integrity: "sha512-GAnd989Zdn/Vsdddi2qTyMYrAjCcdkU2+Wmct2YCU4VOJEbYO0f4jbK2GnuQLsCFCezcTV/IHe3o8WteVNgSSg==",
    tarball: "tabler-icons-3.62.0.tgz",
    expectedLicense: "MIT",
    licenseFile: "TABLER_LICENSE",
    archiveFile: "tabler.tar.gz",
    indexFile: "tabler.tsv",
    variants: ["outline", "filled"],
    defaultVariant: "outline",
    viewBox: "0 0 24 24",
    paintMode: "mixed",
    homepage: "https://tabler.io/icons",
    repository: "https://github.com/tabler/tabler-icons",
  },
  {
    id: "lucide",
    name: "Lucide",
    npmPackage: "lucide-static",
    version: "1.96.0",
    integrity: "sha512-xjj8LLed8VFbH0iG45D7SCUkA/kZbGWP0vCwsufIeZE2TaGMJ4b8yKMY6dguauvTaNpliK1ofjAfiIuHY0USzQ==",
    tarball: "lucide-static-1.96.0.tgz",
    expectedLicense: "ISC",
    licenseFile: "LUCIDE_LICENSE",
    archiveFile: "lucide.tar.gz",
    indexFile: "lucide.tsv",
    variants: ["outline"],
    defaultVariant: "outline",
    viewBox: "0 0 24 24",
    paintMode: "stroke",
    homepage: "https://lucide.dev",
    repository: "https://github.com/lucide-icons/lucide",
  },
  {
    id: "hugeicons-free",
    name: "Hugeicons Free (Stroke Rounded)",
    npmPackage: "@hugeicons/core-free-icons",
    version: "4.5.1",
    integrity: "sha512-tufgZAhqSRbGedE6mFWB1lCWwsYa+qnKty6k78H8wJ/fNaAlY64YqP5i8eT9Mnm1I/JJGNRg93ILRmgsgKEMYA==",
    tarball: "hugeicons-core-free-icons-4.5.1.tgz",
    expectedLicense: "MIT",
    licenseFile: "HUGEICONS_FREE_LICENSE",
    archiveFile: "hugeicons-free.tar.gz",
    indexFile: "hugeicons-free.tsv",
    variants: ["stroke-rounded"],
    defaultVariant: "stroke-rounded",
    viewBox: "0 0 24 24",
    paintMode: "stroke",
    homepage: "https://hugeicons.com",
    repository: "https://github.com/hugeicons/hugeicons",
  },
];

const ALLOWED_LICENSES = new Set(["MIT", "ISC"]);
const ATTR_MAP = {
  clipRule: "clip-rule",
  fillRule: "fill-rule",
  fillOpacity: "fill-opacity",
  strokeOpacity: "stroke-opacity",
  strokeWidth: "stroke-width",
  strokeLinecap: "stroke-linecap",
  strokeLinejoin: "stroke-linejoin",
  strokeMiterlimit: "stroke-miterlimit",
  strokeDasharray: "stroke-dasharray",
  strokeDashoffset: "stroke-dashoffset",
  vectorEffect: "vector-effect",
};

function parseArgs(argv) {
  let stageDir = null;
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === "--stage-dir" && argv[i + 1]) {
      stageDir = path.resolve(argv[++i]);
    } else if (argv[i] === "--help" || argv[i] === "-h") {
      console.log("Usage: node scripts/build-icon-packs.mjs [--stage-dir <dir>]");
      process.exit(0);
    } else {
      throw new Error(`Unknown argument: ${argv[i]}`);
    }
  }
  return { stageDir };
}

function assertSafePackage(spec) {
  const lower = `${spec.id} ${spec.npmPackage}`.toLowerCase();
  if (lower.includes("hugeicons-pro") || lower.includes("wensity") || /(^|[^a-z])pro([^a-z]|$)/.test(lower)) {
    throw new Error(`Refusing non-free/disallowed package: ${spec.npmPackage}`);
  }
}

function verifyIntegrity(filePath, expectedIntegrity) {
  const [algo, expectedB64] = expectedIntegrity.split("-", 2);
  const actualB64 = crypto.createHash(algo).update(fs.readFileSync(filePath)).digest("base64");
  if (actualB64 !== expectedB64) {
    throw new Error(`Integrity mismatch for ${path.basename(filePath)}: expected ${expectedIntegrity}, got ${algo}-${actualB64}`);
  }
}

function runTarExtract(tgzPath, destDir, members = []) {
  fs.mkdirSync(destDir, { recursive: true });
  execFileSync("tar", ["-xzf", tgzPath, "-C", destDir, ...members], { stdio: "pipe" });
}

function assertLicense(pkgJsonPath, spec) {
  const pkg = JSON.parse(fs.readFileSync(pkgJsonPath, "utf8"));
  if (!ALLOWED_LICENSES.has(pkg.license) || pkg.license !== spec.expectedLicense) {
    throw new Error(`Unexpected license for ${spec.npmPackage}: ${pkg.license} (expected ${spec.expectedLicense})`);
  }
}

function escapeXmlAttr(value) {
  return String(value)
    .replaceAll("&", "&amp;")
    .replaceAll('"', "&quot;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;");
}

function minifySvg(rawSvg, { stripTablerSpacer = false } = {}) {
  let svg = rawSvg
    .replace(/^\uFEFF/, "")
    .replace(/<\?xml[\s\S]*?\?>/gi, "")
    .replace(/<!--[\s\S]*?-->/g, "")
    .replace(/\s+class="[^"]*"/g, "")
    .replace(/\s+data-[a-z0-9-]+="[^"]*"/gi, "");

  if (stripTablerSpacer) {
    svg = svg.replace(/<path\s+stroke="none"\s+d="M0 0h24v24H0z"\s+fill="none"\s*\/?>/gi, "");
  }

  // Collapse inter-tag whitespace and internal runs without touching path d tokens needlessly.
  svg = svg
    .replace(/\r?\n/g, " ")
    .replace(/>\s+</g, "><")
    .replace(/\s{2,}/g, " ")
    .replace(/\s+\/>/g, "/>")
    .replace(/<svg\s+([^>]*?)>/, (_, attrs) => `<svg ${attrs.trim().replace(/\s+/g, " ")}>`)
    .trim();

  if (!svg.startsWith("<svg") || !svg.endsWith("</svg>")) {
    return null;
  }
  if (/<(text|tspan|image|foreignObject)\b/i.test(svg)) {
    return null;
  }
  return svg;
}

function toKebabName(exportName) {
  return exportName
    .replace(/FreeIcons$/, "")
    .replace(/Icon$/, "")
    .replace(/([a-z0-9])([A-Z])/g, "$1-$2")
    .replace(/([A-Z]+)([A-Z][a-z])/g, "$1-$2")
    .replace(/([a-zA-Z])([0-9]+)/g, "$1-$2")
    .replace(/([0-9]+)([a-zA-Z])/g, "$1-$2")
    .replace(/[^a-zA-Z0-9-]+/g, "-")
    .replace(/-+/g, "-")
    .replace(/^-|-$/g, "")
    .toLowerCase();
}

function cleanTags(values, iconName) {
  const nameTokens = new Set(iconName.split("-").filter(Boolean));
  const out = [];
  const seen = new Set();
  for (const raw of values) {
    const t = String(raw)
      .toLowerCase()
      .replace(/[\t\r\n]+/g, " ")
      .replace(/^\*new\*$/i, "")
      .trim();
    if (!t || seen.has(t) || nameTokens.has(t)) continue;
    seen.add(t);
    out.push(t);
  }
  return out.slice(0, 16);
}

// Deterministic POSIX ustar tar builder (uid=0, gid=0, mtime=0, sorted paths).
function buildTarGz(entries) {
  const sorted = [...entries].sort((a, b) => (a.path < b.path ? -1 : a.path > b.path ? 1 : 0));
  const chunks = [];

  for (const entry of sorted) {
    const data = Buffer.from(entry.content, "utf8");
    const entryPath = entry.path.replaceAll("\\", "/");
    if (Buffer.byteLength(entryPath, "utf8") > 100) {
      throw new Error(`Archive path exceeds ustar 100-byte name limit: ${entryPath}`);
    }

    const header = Buffer.alloc(512, 0);
    header.write(entryPath, 0, 100, "utf8");
    header.write("0000644\0", 100, 8, "ascii"); // mode
    header.write("0000000\0", 108, 8, "ascii"); // uid
    header.write("0000000\0", 116, 8, "ascii"); // gid
    header.write(`${data.length.toString(8).padStart(11, "0")}\0`, 124, 12, "ascii"); // size
    header.write("00000000000\0", 136, 12, "ascii"); // mtime = 0
    header.write("        ", 148, 8, "ascii"); // checksum placeholder
    header.write("0", 156, 1, "ascii"); // regular file
    header.write("ustar\0", 257, 6, "ascii");
    header.write("00", 263, 2, "ascii");

    let sum = 0;
    for (let i = 0; i < 512; i++) sum += header[i];
    header.write(`${sum.toString(8).padStart(6, "0")}\0 `, 148, 8, "ascii");

    chunks.push(header, data);
    const rem = data.length % 512;
    if (rem !== 0) chunks.push(Buffer.alloc(512 - rem, 0));
  }

  chunks.push(Buffer.alloc(1024, 0)); // end-of-archive markers
  const tarBuf = Buffer.concat(chunks);
  return zlib.gzipSync(tarBuf, { level: 9 });
}

function buildIndexTsv(spec, rows) {
  const sorted = [...rows].sort((a, b) => (a.name < b.name ? -1 : a.name > b.name ? 1 : 0));
  const lines = [
    `# pack=${spec.id} version=${spec.version} license=${spec.expectedLicense} variants=${spec.variants.join(",")}`,
    ...sorted.map((r) => `${r.name}\t${r.variants.join(",")}\t${r.tags.join(" ")}`),
  ];
  return `${lines.join("\n")}\n`;
}

function writePackOutputs(spec, entries, indexRows, licenseText) {
  const packsDir = path.join(OUT_ROOT, "packs");
  const indexDir = path.join(OUT_ROOT, "index");
  const licDir = path.join(OUT_ROOT, "licenses");
  fs.mkdirSync(packsDir, { recursive: true });
  fs.mkdirSync(indexDir, { recursive: true });
  fs.mkdirSync(licDir, { recursive: true });

  const gz = buildTarGz(entries);
  const archivePath = path.join(packsDir, spec.archiveFile);
  fs.writeFileSync(archivePath, gz);

  const tsv = buildIndexTsv(spec, indexRows);
  fs.writeFileSync(path.join(indexDir, spec.indexFile), tsv, "utf8");
  fs.writeFileSync(path.join(licDir, spec.licenseFile), licenseText.replace(/\r\n/g, "\n"), "utf8");

  const sha256 = crypto.createHash("sha256").update(gz).digest("hex");
  const rawBytes = entries.reduce((acc, e) => acc + Buffer.byteLength(e.content, "utf8"), 0);

  return {
    id: spec.id,
    name: spec.name,
    npmPackage: spec.npmPackage,
    version: spec.version,
    license: spec.expectedLicense,
    licenseFile: `licenses/${spec.licenseFile}`,
    archive: `packs/${spec.archiveFile}`,
    index: `index/${spec.indexFile}`,
    sha256,
    bytes: gz.length,
    rawSvgBytes: rawBytes,
    uniqueIcons: indexRows.length,
    svgFileCount: entries.length,
    variants: spec.variants,
    defaultVariant: spec.defaultVariant,
    viewBox: spec.viewBox,
    paintMode: spec.paintMode,
    homepage: spec.homepage,
    repository: spec.repository,
  };
}

async function processPhosphor(spec, pkgDir) {
  assertLicense(path.join(pkgDir, "package.json"), spec);
  const licenseText = fs.readFileSync(path.join(pkgDir, "LICENSE"), "utf8");
  const metaMod = await import(pathToFileURL(path.join(pkgDir, "dist", "index.mjs")).href);
  const iconList = Array.isArray(metaMod.icons) ? metaMod.icons : [];
  const metaMap = new Map();
  for (const item of iconList) {
    const tags = [...(item.tags || []), ...(item.categories || [])];
    if (item.figma_category) tags.push(item.figma_category);
    metaMap.set(item.name, tags);
  }

  const entries = [];
  const byName = new Map();
  let skipped = 0;

  for (const variant of spec.variants) {
    const dir = path.join(pkgDir, "assets", variant);
    const files = fs.readdirSync(dir).filter((f) => f.endsWith(".svg")).sort();
    for (const file of files) {
      let base = file.slice(0, -4);
      if (variant !== "regular" && base.endsWith(`-${variant}`)) {
        base = base.slice(0, -(variant.length + 1));
      }
      const svg = minifySvg(fs.readFileSync(path.join(dir, file), "utf8"));
      if (!svg) {
        skipped++;
        continue;
      }
      entries.push({ path: `${variant}/${base}.svg`, content: svg });
      if (!byName.has(base)) byName.set(base, []);
      byName.get(base).push(variant);
    }
  }

  const indexRows = [...byName.entries()].map(([name, variants]) => ({
    name,
    variants,
    tags: cleanTags(metaMap.get(name) || [], name),
  }));

  if (skipped > 0) console.log(`  [phosphor] skipped ${skipped} unsupported SVGs`);
  return writePackOutputs(spec, entries, indexRows, licenseText);
}

function processTabler(spec, pkgDir) {
  assertLicense(path.join(pkgDir, "package.json"), spec);
  const licenseText = fs.readFileSync(path.join(pkgDir, "LICENSE"), "utf8");
  const metaJson = JSON.parse(fs.readFileSync(path.join(pkgDir, "icons.json"), "utf8"));

  const entries = [];
  const byName = new Map();
  let skipped = 0;

  for (const variant of spec.variants) {
    const dir = path.join(pkgDir, "icons", variant);
    const files = fs.readdirSync(dir).filter((f) => f.endsWith(".svg")).sort();
    for (const file of files) {
      const base = file.slice(0, -4);
      const svg = minifySvg(fs.readFileSync(path.join(dir, file), "utf8"), { stripTablerSpacer: true });
      if (!svg) {
        skipped++;
        continue;
      }
      entries.push({ path: `${variant}/${base}.svg`, content: svg });
      if (!byName.has(base)) byName.set(base, []);
      byName.get(base).push(variant);
    }
  }

  const indexRows = [...byName.entries()].map(([name, variants]) => {
    const meta = metaJson[name] || {};
    const rawTags = [...(meta.tags || [])];
    if (meta.category) rawTags.push(meta.category);
    return { name, variants, tags: cleanTags(rawTags, name) };
  });

  if (skipped > 0) console.log(`  [tabler] skipped ${skipped} unsupported SVGs`);
  return writePackOutputs(spec, entries, indexRows, licenseText);
}

function processLucide(spec, pkgDir) {
  assertLicense(path.join(pkgDir, "package.json"), spec);
  const licenseText = fs.readFileSync(path.join(pkgDir, "LICENSE"), "utf8");

  const dir = path.join(pkgDir, "icons");
  const files = fs.readdirSync(dir).filter((f) => f.endsWith(".svg")).sort();
  const entries = [];
  const indexRows = [];
  let skipped = 0;

  for (const file of files) {
    const base = file.slice(0, -4);
    const svg = minifySvg(fs.readFileSync(path.join(dir, file), "utf8"));
    if (!svg) {
      skipped++;
      continue;
    }
    entries.push({ path: `outline/${base}.svg`, content: svg });
    indexRows.push({ name: base, variants: ["outline"], tags: [] });
  }

  if (skipped > 0) console.log(`  [lucide] skipped ${skipped} unsupported SVGs`);
  return writePackOutputs(spec, entries, indexRows, licenseText);
}

function serializeHugeiconsTuple(nodes) {
  const parts = [];
  for (const node of nodes) {
    if (!Array.isArray(node) || typeof node[0] !== "string") continue;
    const [tag, rawAttrs = {}] = node;
    if (!/^(path|circle|ellipse|rect|line|polyline|polygon)$/.test(tag)) {
      return null;
    }
    const attrParts = [];
    for (const [k, v] of Object.entries(rawAttrs)) {
      if (k === "key" || k === "className" || v === undefined || v === null) continue;
      const svgKey = ATTR_MAP[k] || k;
      attrParts.push(`${svgKey}="${escapeXmlAttr(v)}"`);
    }
    parts.push(`<${tag} ${attrParts.join(" ")}/>`);
  }
  if (parts.length === 0) return null;
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="24" height="24" fill="none">${parts.join("")}</svg>`;
}

async function processHugeicons(spec, pkgDir) {
  assertLicense(path.join(pkgDir, "package.json"), spec);
  const licenseText = fs.readFileSync(path.join(pkgDir, "LICENSE.md"), "utf8");
  const mod = await import(pathToFileURL(path.join(pkgDir, "dist", "esm", "index.js")).href);

  // Deduplicate alias exports by array reference + serialized SVG so we keep one canonical kebab name
  // per distinct icon while preserving alternate alias tokens as search tags.
  const entriesBySvg = new Map(); // svg -> { name, aliases: Set }
  const usedNames = new Set();
  const candidates = [];

  for (const [exportName, value] of Object.entries(mod)) {
    if (!Array.isArray(value)) continue;
    candidates.push({ exportName, value, hasIconSuffix: exportName.endsWith("Icon") });
  }
  // Prefer *Icon exports first and lexicographically earlier names for determinism.
  candidates.sort((a, b) => {
    if (a.hasIconSuffix !== b.hasIconSuffix) return a.hasIconSuffix ? -1 : 1;
    return a.exportName < b.exportName ? -1 : a.exportName > b.exportName ? 1 : 0;
  });

  let skipped = 0;
  for (const { exportName, value } of candidates) {
    const svg = serializeHugeiconsTuple(value);
    if (!svg) {
      skipped++;
      continue;
    }
    const kebab = toKebabName(exportName);
    if (!kebab) {
      skipped++;
      continue;
    }
    if (entriesBySvg.has(svg)) {
      const existing = entriesBySvg.get(svg);
      for (const tok of kebab.split("-")) existing.aliases.add(tok);
      continue;
    }
    let finalName = kebab;
    let suffix = 2;
    while (usedNames.has(finalName)) {
      finalName = `${kebab}-${suffix++}`;
    }
    usedNames.add(finalName);
    entriesBySvg.set(svg, { name: finalName, aliases: new Set() });
  }

  const entries = [];
  const indexRows = [];
  for (const [svg, info] of entriesBySvg.entries()) {
    entries.push({ path: `stroke-rounded/${info.name}.svg`, content: svg });
    indexRows.push({
      name: info.name,
      variants: ["stroke-rounded"],
      tags: cleanTags([...info.aliases], info.name),
    });
  }

  if (skipped > 0) console.log(`  [hugeicons-free] skipped ${skipped} invalid/non-vector entries`);
  return writePackOutputs(spec, entries, indexRows, licenseText);
}

async function main() {
  const { stageDir } = parseArgs(process.argv.slice(2));
  const workDir = fs.mkdtempSync(path.join(os.tmpdir(), "figcraft-icons-"));
  const ownStage = !stageDir;
  const tgzDir = stageDir || path.join(workDir, "tarballs");
  fs.mkdirSync(tgzDir, { recursive: true });

  try {
    const manifestPacks = [];
    for (const spec of PACK_SPECS) {
      assertSafePackage(spec);
      const tgzPath = path.join(tgzDir, spec.tarball);
      if (!fs.existsSync(tgzPath)) {
        if (!ownStage) {
          throw new Error(`Missing staged tarball: ${tgzPath}`);
        }
        console.log(`Fetching ${spec.npmPackage}@${spec.version}...`);
        execFileSync("npm", ["pack", `${spec.npmPackage}@${spec.version}`, "--pack-destination", tgzDir], {
          stdio: "inherit",
        });
      }
      verifyIntegrity(tgzPath, spec.integrity);
      console.log(`Verified ${spec.npmPackage}@${spec.version} (${spec.integrity.slice(0, 20)}...)`);

      const extractDir = path.join(workDir, spec.id);
      const members =
        spec.id === "phosphor"
          ? ["package/package.json", "package/LICENSE", "package/assets", "package/dist/index.mjs"]
          : spec.id === "tabler"
          ? ["package/package.json", "package/LICENSE", "package/icons.json", "package/icons"]
          : spec.id === "lucide"
          ? ["package/package.json", "package/LICENSE", "package/icons"]
          : ["package/package.json", "package/LICENSE.md", "package/dist/esm/index.js"];

      runTarExtract(tgzPath, extractDir, members);
      const pkgDir = path.join(extractDir, "package");

      let meta;
      if (spec.id === "phosphor") meta = await processPhosphor(spec, pkgDir);
      else if (spec.id === "tabler") meta = processTabler(spec, pkgDir);
      else if (spec.id === "lucide") meta = processLucide(spec, pkgDir);
      else meta = await processHugeicons(spec, pkgDir);

      manifestPacks.push(meta);
      const kb = (meta.bytes / 1024).toFixed(1);
      const rawMb = (meta.rawSvgBytes / (1024 * 1024)).toFixed(2);
      console.log(
        `  Built ${meta.archive}: ${meta.uniqueIcons} unique icons / ${meta.svgFileCount} SVGs | raw ${rawMb} MB -> gzipped ${kb} KB | sha256=${meta.sha256.slice(0, 12)}...`
      );
    }

    const manifest = {
      schemaVersion: "1.0",
      generatedBy: "scripts/build-icon-packs.mjs",
      excludedLibraries: [
        {
          name: "Wensity Icons",
          reason: "Free tier (50 icons) is not MIT/open-source and prohibits redistribution in plugins, icon packs, or public repos.",
        },
        {
          name: "Hugeicons Pro",
          reason: "Paid seat-based commercial license prohibiting redistribution; only MIT-licensed @hugeicons/core-free-icons is bundled.",
        },
      ],
      packs: manifestPacks,
    };

    fs.mkdirSync(OUT_ROOT, { recursive: true });
    fs.writeFileSync(path.join(OUT_ROOT, "manifest.json"), `${JSON.stringify(manifest, null, 2)}\n`, "utf8");

    const totalBytes = manifestPacks.reduce((s, p) => s + p.bytes, 0);
    const totalSvgs = manifestPacks.reduce((s, p) => s + p.svgFileCount, 0);
    const totalUnique = manifestPacks.reduce((s, p) => s + p.uniqueIcons, 0);
    console.log(
      `\nDone: ${manifestPacks.length} packs | ${totalUnique} unique icons (${totalSvgs} SVGs) | ${(totalBytes / (1024 * 1024)).toFixed(2)} MB total gzipped archives.`
    );
  } finally {
    fs.rmSync(workDir, { recursive: true, force: true });
  }
}

main().catch((err) => {
  console.error(err.message || err);
  process.exit(1);
});
