---
name: design-audit
description: >-
  Manual trigger only (/design-audit). Runs a zero-vision-token JSON audit of a
  FigCraft file or target screen flagging technical defects (missing fonts,
  unnamed layers, hardcoded hex colors, broken Auto Layout, WCAG contrast,
  design-language drift) and distilled Impeccable/Taste anti-slop defects.
  Invoke only when the user explicitly runs /design-audit or asks to audit or
  critique a FigCraft design; do not auto-trigger during normal builds.
---

# Design Audit (`/design-audit`)

Perform a fast, **zero-vision-token** structured audit of a FigCraft document or specific version frames using native CLI/MCP inspection—never running PNG renders unless the user explicitly asks for a visual check.

> **Evidence-First Posture:** Audit the screen against the design system and platform language that actually governs it. Preserve the product's visual identity, cite exact node IDs/metrics for every finding, and **prefer zero findings over speculative or generic critiques**.

> **Pre-Flight Check:** Follow `skills/design-ui/SKILL.md` (§0 Pre-Flight MCP Connection Guard) before invoking any FigCraft MCP tool.

---

> **On-Demand Rubrics:** Load [`references/copy-and-qa.md`](../../references/copy-and-qa.md) (§3–§4, §6: copy tells, rival-name swap test, **two isolated passes**, Nielsen 10 heuristics `/40`, Cowan `≤4` cognitive load checklist, 5 evaluation personas, 5-dim web/native `/20` audit, honest-gate / negative-control discipline), [`references/taste-craft.md`](../../references/taste-craft.md) (§10 mechanical audit), and [`references/state-machines.md`](../../references/state-machines.md) (§3 removed-signals diff check on `vN -> vN+1` revisions + §4 clearance, peeking-carousel, icon-stroke, separator-vs-border, and destructive-copy deltas) during Step 2. For non-phone platforms or WCAG 2.2 web audits, also load the matching file from `references/platform-specs/` (`ipados.md`, `macos.md`, `watchos.md`, `visionos.md`, `tvos.md`, `web-wcag.md`). Keep `/design-audit` zero-vision-token and JSON-first.

## Step 1 — Scoped Data Gathering (Zero Vision Tokens)

1. Identify the target scope (selected frames, specific version frames on the active page, or `.figcraft` file path). **Never inspect `99 - Archive`** unless the user explicitly asks.
2. Run verified programmatic inspections:
   - `figcraft-cli info --json <FILE>` (page list, node counts, top-level frames, style/variable counts).
   - `design.audit` (`{scope: "page" | "selection", ids?: [...], preset: "recommended" | "strict" | "accessibility", modes?: {"Color": "Light" | "Dark"}}`) — FigCraft's native static audit; run for **both** `"Light"` and `"Dark"` modes.
   - `design.assert` (`{scope: "page" | "selection", ids?: [...], rules: ["token.hardcoded-color"], failOn: "low"}`) — **must pass with 0 findings** (`token.hardcoded-color` is `low` severity, so `failOn: "high"` misses it!), followed by `design.assert {ids?: [...], preset: "recommended", modes: {"Color": "Light" | "Dark"}, failOn: "high", minScore: 80}` for **both** modes.
   - `variable.list` (`{}`) — verify canonical `"Color"` collection name, exact Title Case modes `["Light", "Dark"]`, zero accidental `#000000` missing-mode fallbacks (from omitting `"Dark"` in `variable.create {values: ...}`), zero unintended `Light == Dark` duplicates (from single-`value` creates), and presence of `ink/onAccent` + derived `{alpha}` scrim tokens.
   - `file.fontReport` (`{}`) — detect missing/unavailable font families across all text layers.
   - `inspect.contrast` (`{id}`) on key text, button labels, badges, and input outlines across both `Light` and `Dark` variable modes.
   - Scoped `get_node` reads on the top-level target frame IDs only (avoiding >10 KiB whole-document dumps).

---

## Step 2 — Evaluate All Three Defect Categories

Organize findings across the **5 structured dimensions** (Accessibility, Theming/Tokens, Layout/Responsive, Craft/Anti-Slop, Platform Fidelity):

### A. Technical Defects
1. **Missing Fonts & Parity:** Unavailable font families reported by `file.fontReport` without documented fallbacks (`Roboto`, `Noto Sans`, `Noto Sans Arabic`, `Liberation Mono`, or `Inter` **strictly** as a missing-OS-font fallback). Flag unrequested default `Inter` or overused training-data font defaults (`references/taste-craft.md` §6, `references/impeccable-craft.md` §2).
2. **Unnamed, Generic, or Stale Layers:** Default layer names (`Frame 42`, `Rectangle 7`, `Group 3`) or stale action names contradicting visible labels (e.g., `Btn/HourlyChart` displaying `"Open Radar Map"`) instead of semantic paths (`Header/NavBar`, `Card/OrderRow`).
3. **Hardcoded Hex Colors, Unbound Tokens, Mode Setup Defects & Detached System:** Raw hex fills, strokes, text colors, gradient `stops` (`fills/0/stops/<i>/color`), `effects` colors, or `icons.insert` / `vector.generate` (bundled offline pack) child `VECTOR` layers bypassing `00 - Design System` variables (`token.hardcoded-color`, `token.hardcoded-number`); unbound paint styles (missing `style.bind`); broken Light/Dark setup in `variable.list` (non-canonical mode names like `"light"`/`"dark"`, silent `#000000` Dark fallbacks from omitted `"Dark"` entries, accidental `Light == Dark` duplicates, or missing `ink/onAccent` / derived `{alpha}` scrim tokens); or screens using `0` component instances / `0` variable bindings despite a populated `00 - Design System` page.
4. **Broken Auto Layout, Overflow, Grid Collapse & Spacing Drift:** Manual absolute positioning inside structural lists/headers/cards; fixed-width text layers (`textAutoResize: "none"`) clipping past parent bounds; **horizontal container overflow** (`sum(child widths) + gaps + horizontal padding > parent.width`, e.g., timeline pills where labels touch the progress track); **vertical padding-box overflow** (`child.height > parent.height - topPad - bottomPad`); **2D `layout: "grid"` empty `rowTracks`** allowing tall Row 1 tiles to crush Row 2's vertical gap; asymmetric sibling/card padding; or off-grid spacing (`spacing.off-grid` — ensure `design.configure` sets `grid: 4` when using a 4px sub-grid).
5. **Duplicate Sibling Navigation Icons & Empty List Badges:** Any nav bar, tab bar, or `NavigationView` sidebar where `>= 2` sibling items share the same icon `mainComponentName` or identical vector `path` (missing `instanceSwap` binding), or decorative `star`/circle list badges containing zero foreground icon/avatar layers.
6. **1-Primitive Fake Icons, Maps & Missing Micro-Viz:** Icon frames/slots containing only a single `ellipse` or `rectangle` (including bare yellow circles for sun icons), active filled icons missing interior cutouts (e.g., Calendar turning into a solid square), `More` icons rendered as thick pill blobs, map/radar placeholders built from `<= 2` raw ellipses, or plain text-only metric boxes omitting appropriate **Domain Micro-Visualizations** (`references/os-chrome-and-viz.md` §3).
7. **WCAG Contrast Failures in Both Modes (Verify Hollow Arc Overlaps):** Text below `4.5:1` (normal) / `3.0:1` (large >= 18pt or 14pt bold), or UI controls/borders below `3.0:1` as reported by `inspect.contrast` / `design.audit` in **both** `modes: {"Color": "Light"}` and `modes: {"Color": "Dark"}`. Specifically catch: dark-on-dark unbound text when Dark is active, stuck-light floating capsules or cream gradient scrims, `ink/muted` failing `< 4.5:1` on `bg/canvas`/`bg/surface`/`bg/subtle`, and button labels failing on lightened Dark accents (missing `ink/onAccent`). **Nuance:** confirm visually/geometrically whether text centered inside a transparent `ellipse` `arc` gauge actually sits on the background fill rather than the ring stroke (engine bbox checks can trigger false positives).
8. **Design-Language Drift:** If a preset from `design-languages/*.md` was chosen (e.g., Material 3, Apple HIG, One UI, Fluent 2), flag deviations in radii, shell height, typography scale, or surface layering.

### B. Distilled Impeccable & Taste Skill Anti-Slop Defects
1. **Nested Card-in-Card Clutter:** Boxes inside boxes inside boxes — explicitly including bordered/filled mini-cards wrapped inside another bordered/filled hourly forecast strip or metric container instead of clean typographic grouping or stepped flat surfaces.
2. **Skipped Heading Levels:** Jumping heading hierarchy (`H1` -> `H3` without `H2`) or unclear focal point.
3. **Generic 3-Equal-Card Monotony:** Lazy identical 3-column icon+heading+paragraph card rows where a tighter list, table, asymmetric hierarchy, or primary/secondary split fits the data better.
4. **Overcrowded Density & Kicker Clutter:** Excessive eyebrow/kicker pills above every title, gradient text on body/section headers, one-sided colored accent bars pasted onto rounded cards, emoji used as UI icons, Lila Rule default AI-purple glow (or gratuitous violet gradients unless purple is an explicit brand color), or ungrounded decorative fluff.
5. **Shape Consistency Lock Breaks:** Mixing inconsistent corner radii across sibling cards, buttons, or inputs.
6. **Business-Type Aesthetic Mismatch:** E.g., dark glassmorphism or neon accents applied to a calm cafe, bakery, clinic, or local service app instead of grounded flat surfaces and sharp typography.
7. **Copy Craft, Template Leaks & Cross-Screen Consistency:** Any Lorem Ipsum, `"Title here"`, `"Card Title 1"`, `"Card 1"`, placeholder `"John Doe"`, **literal template/component names leaking into visible UI copy** (e.g., `"Now Bar"`, `"Tab Bar"`, `"FAB"`), AI-slop buzzwords (*Elevate*, *Seamless*, *Unleash*, *Revolutionize*), trailing periods on short fragment captions, stale relative dates (`"340 days ago"`), pluralization errors (`"1 member"` vs `"1 members"`), inconsistent city state-codes/unit suffixes/time spacing across sibling screens (`68°F` vs `68°`, `"1 PM"` vs `"1PM"`), vague button labels (prefer `2–4` word action+object labels like *"Send invoice"*), or extraneous cognitive load.

### C. Platform Fidelity & Anti-Pattern Check (JSON-First, Zero Automatic PNG Renders)

Whenever a company design language from `design-languages/*.md` is active (Apple HIG, Material 3, Fluent 2, Samsung One UI), inspect the scoped `get_node` JSON tree (chrome frame dimensions, status bar text nodes, fills/opacity/blur/strokes, corner radii, and font weights — **zero PNG renders**) against that preset's **Native Platform Guide** and **Concrete Do vs. Don't Pairs**:

1. **Cross-Platform Chrome, Hardware Leaks & Status Bar Consistency (`iOS 27` & `Stock Android 17`):**
   - Flag iOS `9:41` status text, Dynamic Island pills, double-bezel outlined iOS battery icons, rounder iOS pill-capped Wi-Fi arcs, or Apple translucent tab bars leaking into Android (Material 3 / Samsung One UI).
   - Flag Android punch-hole cutouts, solid-filled M3E battery pills, 3-button nav bars, or Material FABs leaking into Apple HIG; on Android, flag legacy pre-Android 16 QPR1 **vertical batteries, cellular right-triangles, or Wi-Fi-before-Cellular order** instead of canonical **stock Android 17** `Chrome/Android-StatusBar` (`Cellular → Wi-Fi → horizontal pill Battery`, `references/os-chrome-and-viz.md` §2B).
   - Flag mobile screens whose status bar is a **detached one-off frame** instead of an instance of `00 - Design System`'s canonical `Chrome/iOS-StatusBar` (§2A) or `Chrome/Android-StatusBar` (§2B), **off-center hardware cutouts** (`|(cutout.x + cutout.width / 2) - (screen.width / 2)| > 1`), or **missing/placeholder battery/Wi-Fi/signal geometry** (e.g., missing `BatteryCap` terminal nub, empty `AndroidStatusIcons`, or non-vector placeholder shapes).
   - Flag missing Windows 11 `AppWindowTitleBar` + right-aligned Minimize/Maximize/Close caption controls (or leaked macOS traffic-light circles) on WinUI 3 / Fluent 2 desktop screens.
2. **Surface Material & Native Chrome Fidelity:**
   - Flag flat opaque web-style headers, tab bars, or hard rectangular cards where the active preset requires translucent/Liquid Glass or atmospheric vibrancy surfaces (Apple HIG), stepped tonal containers without heavy black drop shadows (Material 3), Mica backdrop + crisp `1px` elevation strokes (Fluent 2), or AMOLED `#000000` canvas + `#17171A` grouped blocks (One UI Dark).
   - Flag stacked glass-on-glass layers (Apple HIG) or pure `#000000` base dark surfaces on Material 3.
3. **Typography Weights & Optical Role Fidelity:**
   - Flag off-spec display weights (e.g., heavy `Bold`/`Black` hero numerals on iOS Weather/Clock where HIG calls for `Thin`/`Light` optical display weights, or unemphasized Material 3 Expressive headers).
4. **Geometry, Topology, Dead-Space & Native Control Idioms:**
   - Flag sharp/small corners on One UI section cards (`26px` rounding rule), oversized mobile pills on Fluent 2 desktop (`4px` controls / `8px` cards), or interactive controls trapped in the upper Viewing Area on One UI.
   - Flag **desktop dead-space voids** and **mobile top-bar framing**: desktop frames (`>= 1280px`) leaving `> 25%` unallocated empty canvas below/right of primary content, or inconsistent `y: 0` top-bar framing on mobile.
   - Flag **cross-platform wireframe cloning** (`"1 wireframe, 3 skins"`): multi-language comparisons sharing the exact same screen layout skeleton and navigation slot count across Apple HIG, Material 3, and Fluent 2 instead of native app-archetype topologies.
5. **`00 - Design System` Hygiene, Data-Copy Parity & Alignment Precision:**
   - Flag **`00 - Design System` collisions**: `< 48px` vertical gaps between top-level section frames, `< 44px` clearance above `component`/`componentSet` nodes (colliding purple `❖` headers), icon grid pitch `< 88px × 68px`, or unlabeled color swatches missing token name + hex.
   - Flag **data-copy parity, legend & style-weight mismatches**: section headings claiming a count that differs from rendered rows (e.g., `7-DAY FORECAST` displaying only 5 rows), precipitation legend bars omitting `"Heavy"`, or `00 - Design System` text styles defined at different weights than rendered overrides (e.g., style `Regular` vs screen `Extra Light`).
   - Flag **chart & baseline misalignments**: sparkline/curve sample X coordinates drifting from column label centers, text sitting `< 12px` from adjacent visual badges/gauges, or sibling cards in a horizontal row having unequal heights or misaligned footer baselines.

---

## Step 3 — Audit Report & Optional Bounded Fix Pass

1. Present a concise report following `references/copy-and-qa.md` §4: *Design Specificity Verdict* (complete holistic taste review **before** anchoring on automated JSON lint!), **Nielsen `/40` + 5-dim `/20` score band** (where applicable), **Persona Red Flags**, and a severity-ranked table using **`P0` (Blocking)** / **`P1` (High)** / **`P2` (Medium)** / **`P3` (Polish)** bands with exact **Node ID**, **Category**, **Evidence**, and **Recommended Fix** (never merge or silently abandon findings — mark impossible items `ABANDON: <ID> <reason>` per `references/copy-and-qa.md` §6).
2. Ask if the user wants a **single bounded remediation pass**:
   - If approved, follow the **Hard Prerequisite** first (duplicate `vN` -> `vN+1` + add on-canvas changelog note + prune >3 versions to `99 - Archive`).
   - Run `design.fix` (`{ids: [...]}`) for auto-fixable findings plus one batched `command.batch` call for structural/token fixes.
   - Re-run `design.audit` (both `Light` and `Dark`), `design.assert {ids: [...], rules: ["token.hardcoded-color"], failOn: "low"}`, and `design.assert {ids: [...], modes: {"Color": "Light" | "Dark"}, failOn: "high", minScore: 80}` on the new version to confirm both modes switch cleanly with zero hardcoded colors, then save (`file.save`).
3. **Optional 1-Shot Visual Confirmation (`8-Point Visual QA Checklist`):** Keep `/design-audit` JSON-first by default; invoke **1 single `screenshot`** only when the user explicitly asks for a visual fidelity check or immediately after a major `v1` remediation pass, reconciling findings against the **8-Point Visual QA Checklist** (each point maps directly to Sections A–C above):
   1. Zero text clipping, padding overflow, or timeline crowding (`A.4`).
   2. Distinct, semantically accurate per-item icons & no empty decorative list badges (`A.5`).
   3. Real multi-path icon & micro-viz craft (`A.6`, `references/os-chrome-and-viz.md` §3).
   4. Authentic material depth, bound `00 - Design System` components/variables, `0` `token.hardcoded-color` findings, & clean `Light`/`Dark` mode switch (`A.3`, `A.7`, `C.2`).
   5. Balanced viewport density with no dead voids & consistent `y: 0` mobile top-bar framing (`C.4`).
   6. True native OS feel, platform-specific topology, zero template-label leaks & consistent cross-screen formatting (`B.7`, `C.1–C.4`).
   7. `00 - Design System` canvas hygiene — zero colliding `❖`/frame labels, labeled swatches & synced style weights (`C.5`).
   8. Data-copy parity, `layout: "grid"` `rowTracks`, sparkline-to-column X alignment, `>= 12px` text-to-badge clearance, & equal sibling card heights / aligned footer baselines (`A.4`, `C.5`).
