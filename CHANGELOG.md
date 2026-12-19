# Changelog

All notable changes to `figcraft-studio` are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.4.0] - 2026-12-19

### Added & Upgraded

- **On-Demand Phase 2 Code Polish Reference ([`references/code-polish-checklist.md`](references/code-polish-checklist.md)):**
  - Zero-token-overhead in Phase 1 (loaded only by `/figcraft-to-code` Step 4). Distills free, MIT-licensed engineering checklists covering semantic accessibility (`fixing-accessibility`), compositor & scroll motion performance (`fixing-motion-performance`), mobile-native web & zero-CLS ergonomics (`mobile-native`, `fix-layout-shift`, `gestures`), clean compound-component mapping from FigCraft `componentSet` variants (`composition-patterns`), native React `<ViewTransition>` continuity (`react-view-transitions`), and web interface best practices (`web-interface-guidelines`).
- **Phase 1 Copy Craft, Micro-Craft & Brief Acceptance Criteria (`rules/design-standards.md`, `/design-ui`):**
  - Added plain-language action+object CTA copy discipline, anti-buzzword bans (*Elevate*, *Seamless*, *Unleash*, *Revolutionize*), realistic absolute-date switching after 1 week, accurate pluralization, eased multi-stop fade gradients, and `-0.02em` large display heading tracking (preserving the Font-Conflict Precedence Rule).
  - Added a 3–5 bullet **Acceptance Criteria** block to `DESIGN_BRIEF.md` verified during Step 4's 1-shot Visual Self-QA Gate.
- **Adversarial Edge-Case Fixtures (`/design-states`):**
  - Upgraded Long-Text Overflow & Error states with realistic worst-case stress-test inputs (compound diacritic names, 1-letter names, unbreakable emails, `99,999+` counts, missing optional fields, and item-specific retry CTAs).
- **Evidence-First Audit & Native Platform Slop Tests (`/design-audit`, `apple-hig.md`, `google-material-3.md`):**
  - Upgraded `/design-audit` with an evidence-first / identity-preserving posture, Cognitive Load + Copy Craft checks, and `P0`–`P3` severity bands.
  - Added native iOS ("ported from a website") and Android ("iOS wearing Android's skin") slop-test checks to Apple HIG and Material 3 Expressive guides.
- **Open-Source Attributions & CI (`THIRD_PARTY_NOTICES.md`, `README.md`, `validate-plugin.yml`):**
  - Added full MIT notices for `ibelick/ui-skills` + `ibelick/skills` (Julien Thibeaut) and MIT-licensed Vercel Labs UI skills (`vercel-labs/web-interface-guidelines`, `composition-patterns`, `react-view-transitions`), updated existing Taste Skill / Emil / Impeccable entries, and enforced `references/code-polish-checklist.md` in CI.

## [1.3.1] - 2026-12-19

### Added & Polished

- **`00 - Design System` Canvas-Chrome Spacing Spec (`rules/design-standards.md`, `/design-ui`):**
  - Requires `>= 48px` vertical gaps between top-level section frames, `>= 44px` vertical clearance above `component` / `componentSet` nodes (accounting for FigCraft's external `~20–24px` gray and purple `❖` headers), `>= 88px × 68px` icon component grid pitch with concise names, and labeled color swatches (token name + hex + Light/Dark rows).
- **Expanded 8-Point Visual Self-QA Gate (Includes `00 - Design System`):**
  - Extends the `v1` 1-shot Visual Self-QA Gate to also screenshot `00 - Design System` once, and upgrades the checklist from 6 to **8 checks** across `rules/design-standards.md`, `/design-ui`, `/design-explore`, and `/design-audit` — adding Check #7 (`00 - Design System` canvas hygiene) and Check #8 (data-copy parity, sparkline-to-column X alignment, `>= 12px` text-to-badge clearance, and equal sibling card footer baselines).
- **Platform Precision Notes (`design-languages/google-material-3.md`, `design-languages/apple-hig.md`):**
  - Reinforced leading `18dp` checkmark (`✓`) on selected M3 Filter Chips + sparkline column-center X alignment in **Concrete Do vs. Don't Pairs**.
  - Added forecast header-to-row count parity (`7-DAY FORECAST` = 7 rows) and `>= 4px` compass label-to-tick-ring clearance to Apple HIG.

## [1.3.0] - 2026-12-19

### Added & Fixed

- **Reusable On-Demand OS Chrome & Micro-Visualization Recipes ([`references/os-chrome-and-viz.md`](references/os-chrome-and-viz.md)):**
  - Verified FigCraft `0.21.0` JSON snippets for iOS Dynamic Island + Weather minimal toolbar, Android punch-hole + gesture bar, Windows 11 `AppWindowTitleBar` + `NavigationView` (`instanceSwap`), IBM Carbon `UI Shell` header, multi-stop gradient range bars, `arc` radial gauges, SVG sparkline curves, layered radar maps, and `text.fit`.
- **FigCraft `design.assert`, `text.fit`, & Built-In Icon Libraries:**
  - Wired `design.assert` (including Light/Dark `modes` assertions) into `/design-audit` as a read-only pass/fail quality gate.
  - Wired `text.fit` into `/design-ui` and `/design-states` to eliminate metric-card and overflow text clipping.
  - Added optional **Phosphor Icons & Bootstrap Icons** enablement guidance in `/figcraft-setup` (`icons.libraries` / `icons.search` / `icons.insert`).
  - Verified `proto.interaction.add` parameters in `/design-prototype` and added native `smartAnimate` + spring easing presets (`gentle`, `quick`, `bouncy`).
- **Consistent 1-Shot Visual Self-QA Across All Generation Skills:**
  - Aligned `/design-states`, `/design-responsive`, and `/design-rtl` with the 1-shot composite Visual Self-QA Gate (while keeping minor follow-up tweaks zero-screenshot).
- **Single-Server Clarity, Version Sync, & CI Enforcement:**
  - Synced `plugin.json`, `manifests/platform-matrix.json`, and `CHANGELOG.md` to `1.3.0`; documented `/figcraft-help` and `references/os-chrome-and-viz.md` in `README.md`; kept `figcraft-window` as the sole primary MCP name outside `/figcraft-setup`'s opt-in note.
  - Added CI assertions in `.github/workflows/validate-plugin.yml` enforcing `plugin.json == platform-matrix.json == CHANGELOG.md` version parity, `README.md` coverage of every `skills/*/SKILL.md`, and presence of `references/os-chrome-and-viz.md`.

## [1.2.0] - 2026-12-19

### Changed & Added

- **Comprehensive On-Demand Native Platform Guides (`design-languages/*.md`):**
  - Expanded all 5 presets from ~60-line cheat sheets into structured ~160–185 line real guides covering: (1) Philosophy & Visual Signature, (2) Layout & Navigation Decision Matrix (separating utility vs. multi-tab vs. settings vs. flagship desktop vs. web apps — including WinUI 3 vs. Fluent React v9), (3) verified **FigCraft 0.21.0 Material & Geometry Recipes** (`effect.add {type: "glass"}`, `backgroundBlur`, `cornerSmoothing`, `strokeSides`, multi-stop gradients, `arcStart`/`arcSweep`/`arcInner`, `star`/`polygon`, `layout: "grid"`, `fontVariations`, `features: {"tnum": true}`, `vector.generate {svg}`, `icons.insert`), (4) complete Typography & Color Systems (full 30-style M3 Expressive ramp, HIG `Thin`/`Light` hero numerals, Carbon 4-theme matrix + Productive/Expressive ramps), (5) Component Blueprints & Interactive States with `instanceSwap` icon discipline, and (6) Concrete Do vs. Don't Pairs.
- **1-Shot Mandatory Visual Self-QA Gate (`rules/design-standards.md`, `/design-ui`, `/design-explore`, `CONTRIBUTING.md`):**
  - Replaced the blanket render ban with **1 composite `screenshot` self-QA pass** (6-Point Visual QA Checklist + max 1 bounded fix pass) on new `v1` builds and major layout pivots, while keeping minor `v1 -> v2` revisions strictly zero-screenshot.
- **Typography Cap Fix & Platform-First IA (`/design-ui`, `/design-explore`):**
  - Removed the conflicting `<= 5` compact typography ramp cap whenever a company design-language preset is active (applying it strictly to custom/unbranded screens).
  - Added explicit **Platform-First Information Architecture** banning "1 wireframe skeleton, 3 skins" across multi-language comparisons.
- **Iconography, Component-Swap & Micro-Viz Craft Rules (`rules/design-standards.md`, `/design-audit`):**
  - Added hard bans on 1-primitive fake icons, 2-oval map placeholders, duplicate sibling nav icons (requiring `instanceSwap` or distinct SVGs), card-in-card hourly strips, and desktop dead-space voids (`> 25%`).
  - Strengthened `/design-audit` and `.github/workflows/validate-plugin.yml` (enforcing all 6 required Language Guide sections, line-budget bounds, and regression guards against the blanket screenshot ban or preset typography cap).

## [1.1.0] - 2026-12-18

### Changed & Added

- **Native Platform Anatomy Overhaul (`design-languages/*.md`):**
  - Rebuilt all 5 on-demand presets against latest official docs — Apple HIG (Liquid Glass & SF Symbols), Google Material 3 Expressive (tonal containers, 30-style type ramp, expanded shape library, Android chrome), Microsoft Fluent 2 / WinUI 3 (Windows 11 `AppWindowTitleBar`, `NavigationView`, Mica/Acrylic, `1px` elevation strokes), Samsung One UI 7/8 (Viewing vs. Interaction areas, Squircle geometry, Now Bar), and IBM Carbon v11 (`UI Shell`, 4 inline themes, layer tokens, `0px` sharpness) — each with Native Chrome & Hardware Framing, Materials/Depth, Typography Weights, Iconography/Component Idioms, and an explicit Anti-Patterns / Never Mix checklist.
- **Mandatory Pre-Brief Web Research Gate (`/design-ui` & `/design-explore`):**
  - Requires 2–3 targeted web searches before drafting `DESIGN_BRIEF.md` on every new design or visual direction (even when a company design language is explicitly requested), distilling 3–5 concrete visual takeaways + sources into an `"Inspiration & Platform Fidelity Notes"` block before touching the canvas.
  - Token-saving scope rule skips web research on minor incremental `v1 -> v2` revisions unless fresh inspiration or a design-language switch is requested.
- **Platform Fidelity & Anti-Pattern Audit Pass (`/design-audit`):**
  - Added a JSON-first, zero-automatic-PNG-render audit pass (`Section C`) flagging cross-platform chrome leaks, surface-material drift, off-spec typography weights, and native control/geometry violations against the active design-language preset.

## [1.0.0] - 2026-12-18

### Added

- **Core Antigravity Plugin Bundle:**
  - `plugin.json` manifest following Antigravity's exact top-level schema, with global MCP registration via `/figcraft-setup` (defaulting to single-server `figcraft-window` with `--when-closed headless` to minimize MCP token overhead; `figcraft-headless` optional opt-in).
  - Strictly scoped UI design governance rules in `rules/design-standards.md` (dormant on unrelated coding tasks) enforcing a pre-flight MCP connection guard, non-destructive `v1 -> v2` versioning, on-canvas changelogs, `99 - Archive` pruning + read ban, `00 - Design System` first, batched mutations, zero unsolicited PNG renders, Business-Type Aesthetic Matching, anti-slop bans, and the Font-Conflict Precedence Rule.
- **10 Lifecycle Skills:**
  - `/figcraft-setup` — Cross-OS detection, `PATH` registration guidance, and live/headless MCP verification.
  - `/design-explore` — 2–3 side-by-side A/B visual explorations with optional 1–10 steering dials.
  - `/design-ui` — Core iterative UI/UX screen design and non-destructive revision workflow.
  - `/design-states` — Loading (Skeleton), Empty, Error, and Long-Text Overflow state generation.
  - `/design-rtl` — Optional, dormant-on-LTR mirrored RTL generation with native text direction and logical-property handoff notes.
  - `/design-responsive` — Mobile, Tablet, and Desktop breakpoint generation tagged with `responsive.set`.
  - `/design-prototype` — Interactive flows, transitions, overlays, and back actions in FigCraft.
  - `/design-audit` — Zero-vision-token JSON audit (`file.fontReport`, `design.audit`, `inspect.contrast`) plus anti-slop craft checks.
  - `/design-tokens-sync` — Bidirectional sync for W3C DTCG `tokens.json`, CSS, Tailwind v4, Dart, and Uno formats.
  - `/figcraft-to-code` — Fresh-chat Phase 2 code handoff with W3C DTCG tokens, Code Connect mappings, asset export, and tactile interaction polish.
- **5 On-Demand Company Design Languages:**
  - Google Material 3, Apple HIG, Samsung One UI, Microsoft Fluent 2 (WinUI 3 & Fluent UI React v9), and IBM Carbon (v11).
- **Multi-Platform Packaging & CI:**
  - `manifests/mcp.macos-linux.json`, `manifests/mcp.windows.json`, and `manifests/platform-matrix.json` using explicit `<USER_HOME>` and `<PROJECTS_ROOT>` placeholders.
  - One-command project linkers (`scripts/link-project.ps1` Windows Directory Junction and `scripts/link-project.sh` macOS/Linux symlink) for isolated workspace linking from a single clone.
  - GitHub Actions validation workflow (`.github/workflows/validate-plugin.yml`) enforcing JSON/YAML syntax, required plugin files, skill frontmatter, and zero hardcoded paths or secrets.
  - Full MIT and Apache-2.0 open-source attributions in `THIRD_PARTY_NOTICES.md`.
