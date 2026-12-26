# Changelog

All notable changes to `figcraft-studio` are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.0] - 2026-12-26

### Added

- **Repo Hygiene & Release Parity (`v2.0.0`):**
  - Updated `plugin.json`, `manifests/platform-matrix.json`, `README.md` (exact rule token count, manual-install `assets/`+`scripts/` notes, `/figcraft-help data`, `assets/illustration-styles/` section), `skills/figcraft-setup/SKILL.md` (removed hardcoded `28` MCP tool count), `skills/figcraft-help/SKILL.md` (read-only scope updated), `rules/design-standards.md` (compact pointer covering all v2 references), and `.github/workflows/validate-plugin.yml` `required_files` to guard all new v2 files in CI.

- **Motion Craft, Choreography, Review & Interruption Rules (`references/motion-recipes.md` §5, `references/code-polish-checklist.md` §2) — Phase B Stage 5:**
  - Distilled FigCraft-compatible, non-runtime principles from the remaining `emilkowalski/skills` modules (`82d613b20ae1`, MIT: `animate/`, `choreograph/`, `review-animations/`, `improve-animations/`, `find-animation-opportunities/`, `interrupt-ui/`, `animation-vocabulary/`, `prototype/`) into `references/motion-recipes.md` §5 without touching verified `0.21.0` `proto.*`/`motion.*` schemas: 4-Question Animation Gate (`100+/day` skip, `5–7` cap), zero `easeIn`/`EaseIn` or `scale(0)` entrances, Lead/Support/Decoration/Static choreography, one-entrance-per-container, non-uniform staggers, shared timing family, RTL `push` mirroring, variant tradeoff discipline, and compact motion vocabulary.
  - Added `interrupt-ui` interruption safety bullets (current-position springs, no `isAnimating` guards, `pointer-events: none` on closing overlays, cancel stale timers) to Phase 2 `references/code-polish-checklist.md` §2.
  - Wired into `/design-prototype` Step 1 and updated `THIRD_PARTY_NOTICES.md` (Section 2) and `README.md`. Excluded all Swift, Expo, Sonner, React, and Framer Motion runtime code.
- **Extended Native Platform & WCAG 2.2 Specs (`references/platform-specs/`) — Phase B Stage 4:**
  - Added 6 concise on-demand specs adapted from `ehmo/platform-design-skills` (`571fd52e2d97`, MIT): `ipados.md`, `macos.md`, `watchos.md`, `visionos.md`, `tvos.md`, and `web-wcag.md` — excluding `Apple_HIG.pdf` (`2.4 MB`), duplicate `AGENTS.md`/`CLAUDE.md`, and Swift/CSS runtime code.
  - Added surgical 1-row gap checks to `design-languages/apple-hig.md` (non-gesture alternatives, permission rationale, `≤3` skippable onboarding) and `design-languages/google-material-3.md` (Top App Bar `2–3` action cap, Snackbar placement + `Undo`, Dialog Dismiss-left/Confirm-right order) while preserving canonical iOS 27 and stock Android 17 status bars intact.
  - Wired on-demand into `/design-ui`, `/design-responsive`, and `/design-audit`, and registered in `manifests/platform-matrix.json`, `THIRD_PARTY_NOTICES.md` (Section 13), and `README.md`.
- **Component State Machines, Cue-Gated Stress Harness & Non-Overlapping Precision Deltas (`references/state-machines.md`) — Phase B Stage 3:**
  - Added on-demand [`references/state-machines.md`](references/state-machines.md) adapting strictly non-overlapping value from `jakubkrehel/skills` (`fbe6ed9e134a`, MIT): reachable-only component state matrices & out-of-system grouped switcher (`state-machine/`), cue-gated stress axes + `10×` quantity + `320px`/flex-squeeze containers + on-canvas break notes (`break/`), `vN -> vN+1` removed-signals diff audit + equivalent-replacement whitelist (`interface-review/removed-signals.md`), and unique precision deltas (12px/24px control clearance, peeking-carousel formula, icon-side `-2px` optical pad, play `+2px`, image `1px` edge outline, icon stroke-to-text weight, `separator` ≠ `border`, destructive & parallel status copy templates, `≥3`-line paragraph own-script bidi alignment). Rejected upstream's em-dash aside suggestion to preserve `copy-and-qa.md` §3 consistency.
  - Wired on-demand into `/design-states`, `/design-prototype`, and `/design-audit`, and registered in `manifests/platform-matrix.json`, `THIRD_PARTY_NOTICES.md` (Section 12), and `README.md`.
- **SVG Illustration Style Catalog (`assets/illustration-styles/`, `references/illustration-styles.md`) — Phase B Stage 2:**
  - Bundled 14 sanitized MIT-licensed `style.json` specs (`MengTo/Skills` `agent-skills/illustration/`, commit `e822e1e038c9`) with SHA-256 checksums in `assets/illustration-styles/manifest.json` + verbatim `LICENSE`, marking every upstream palette with `seedPaletteOnly: true` so sample colors act strictly as role/value-ratio references rather than forced hexes. Excluded all PNG/WebP renders (~11.6 MB), HTML demos, example `.svg`s, Node scripts, and non-illustration categories.
  - Added on-demand [`references/illustration-styles.md`](references/illustration-styles.md) covering all 14 styles + `isometric-v2` cutaway rules, FigCraft `0.21.0` `vector.generate {svg}` safety + `variable.bind` workflow, conflict reconciliation with `references/taste-craft.md` §8.2, and universal hand/handedness/pose/contact craft rules.
  - Wired on-demand into `/design-states` (Empty State), `/design-ui`, `/design-explore`, and `references/os-chrome-and-viz.md` (§1), and registered in `manifests/platform-matrix.json`, `THIRD_PARTY_NOTICES.md` (Section 11), and `README.md`.
- **Offline Design Data & Zero-Dependency Query Tools (`assets/design-data/`, `scripts/get-style.ps1`, `scripts/get-style.sh`) — Phase B Stage 1:**
  - Bundled 10 lean MIT-licensed CSV datasets (~523 KB uncompressed, SHA-256 verified in `assets/design-data/manifest.json`) from `nextlevelbuilder/ui-ux-pro-max-skill` (`6ee57c6a2942`): `styles` (89), `colors` (194), `typography` (74), `products` (194), `ui-reasoning` (194), `charts` (25), `landing` (34), `ux-guidelines` (141), `app-interface` (32), and `motion` (20), plus verbatim `assets/design-data/LICENSE`. Excluded heavy/redundant upstream files (`google-fonts.csv`, `google-font-licenses.json`, `phosphor-icons-upstream.json`, `icons.csv`, `stacks/*.csv`, `react-performance.csv`, upstream metadata JSONs, and Python scripts/tests).
  - Added cross-platform zero-dependency helpers `scripts/get-style.ps1` (PowerShell 5.1+) and `scripts/get-style.sh` (POSIX bash + `awk`) supporting `domains`, `search`, and `brief` — skipping the 9 deprecated `styles.csv` entries by default, stripping web/code bloat columns unless `-Raw`/`--raw` is set, and demoting/flagging the 8 `Inter`-bearing rows in `typography.csv` with `fontWarning` per the Strict Font Rule.
  - Wired optional on-demand usage into `/design-explore`, `/design-ui` (Workflow A), and `/figcraft-help` (new `/figcraft-help data` filter), and registered provenance in `manifests/platform-matrix.json`, `THIRD_PARTY_NOTICES.md` (Section 10), and `README.md`.
- **4 Full FigCraft-Adapted On-Demand Craft Playbooks (`references/`):**
  - **`references/taste-craft.md`** — adapted from `Leonxlnx/taste-skill` (v2.6) and `taste-skill-classics`: 5 visual-direction archetype playbooks (Brutalist/Telemetry, Minimalist/Editorial, Soft/Tactile incl. Double-Bezel & Button-in-Button, Stitch, Editorial/Bento 2.0), unified steering dials, layout rhythm/12-col grids/scene roles, hero/card/panel/UI-fragment rules, OKLCH calibration & palette rotation, typography, icons/diagrams/data pictures, photography direction, drawn objects/scenes/mascots, redesign protocol, and pre-ship mechanical audit.
  - **`references/impeccable-craft.md`** — adapted from `pbakaus/impeccable` (v4.13.21): 4 visual-authority cases, 5-step world derivation across ≥3 material families, 6-block Direction Contract, 4 AI-default cluster warnings, training-data font defaults, craft floor, 3-option composition exploration & comp-to-region contract, `Operate`/`Persuade`/`Experience`/`Read` mode rules, `typeset`/`colorize`/`layout` disciplines, 6 steering playbooks (`bolder`/`quieter`/`distill`/`delight`/`clarify`/`polish`), and native iOS/Android & cross-device adaptation (with nested `ehmo/platform-design-skills` MIT attribution).
  - **`references/visual-microcraft.md`** — adapted from `emilkowalski/skills` (static craft only): 7 static micro-craft fixes, Apple static materials/type/8 foundations/wayfinding, `ui-research` evidence discipline, `learn-taste` rule-capture workflow, and the full 19-signature / 77-row `break-ui` adversarial fixture catalog.
  - **`references/copy-and-qa.md`** — adapted from `taste-skill` copywriting suite (`copy-voice`, `copy-registers`, `copy-moves`, `copy-tells`), `impeccable` (`critique`, `critique-rubric`, `audit`, `audit.native`, `harden`, `onboard`), and `unlazy` (`gates`, `method`): Voice Card, 12 registers, 14 hero forms, 1st/2nd-gen copy tells, two-pass critique, Nielsen `/40`, Cowan `≤4` cognitive load, 5 personas, 5-dim `/20` audit, Arabic/Persian/Kurdish/Turkish i18n hardening, 5 empty-state types, 4-pass quality discipline, and honest anti-silent-abandonment gates.

### Changed

- **Neutral Color Placeholders in `references/os-chrome-and-viz.md`:** Removed hardcoded warm cream/espresso hex examples (`#F5F1EA`, `#161311`, `#231F1B`, `#F5F0E8`, `#FFFDFA`) from Section 0 to eliminate palette anchoring across unrelated projects; expanded the Placeholder Rule to cover Sections 0–3.
- **Strict Font Rule (No Default `Inter`):** Updated `rules/design-standards.md`, `/design-ui`, `/design-explore`, `/design-audit`, `/design-responsive`, `manifests/platform-matrix.json`, and `THIRD_PARTY_NOTICES.md` so `Inter` (`Inter Tight`, `Inter Display` included) is never used as a default design choice — only when explicitly requested or strictly as a missing-OS-font fallback.
- **Independent Per-Direction `/design-explore`:** Each direction (`DirA`, `DirB`, `DirC`) now carries its own archetype/world, independent dials (`V / D / M`), own font pairing, own copy register, and isolated palette (`Color/DirA..C` or exploration hexes promoted to `00 - Design System` only upon picking a winner), running `color.contrast` only during exploration (skipping `token.hardcoded-color` until `/design-ui` & `/design-audit`).
- **On-Demand Wiring Across Skills & Docs:** Wired the 4 new references strictly on demand into `/design-explore`, `/design-ui` (Workflow A new `v1` builds & explicit steering cues only), `/design-audit`, `/design-states`, and `/design-responsive`, keeping `rules/design-standards.md` lean and zero overhead in unrelated chats or minor `v2` tweaks.

## [1.7.0] - 2026-12-26

### Added

- **4 Bundled Offline MIT/ISC Icon Packs (`assets/icons/`, `scripts/get-icon.ps1`, `scripts/get-icon.sh`, `scripts/build-icon-packs.mjs`):**
  - Bundled **15,837 unique icons (24,776 SVGs)** offline as 4 deterministic, checksum-verified `.tar.gz` archives (~3.43 MB total) with plain-text `.tsv` tag indexes and verbatim upstream license files under `assets/icons/licenses/` (zero Git LFS, zero `node_modules/`, zero Python/Node runtime dependency):
    - **Phosphor Icons** (`@phosphor-icons/core@2.1.1`, MIT): 1,512 icons × 6 weights (`regular`, `thin`, `light`, `bold`, `fill`, `duotone`) = 9,072 SVGs (~1.33 MB gzipped).
    - **Tabler Icons** (`@tabler/icons@3.62.0`, MIT): 5,750 unique icons / 7,129 SVGs (`outline`, `filled`; empty `0 0 24 24` spacer paths stripped) (~0.53 MB gzipped).
    - **Lucide** (`lucide-static@1.96.0`, ISC + MIT Feather attribution): 2,537 `outline` SVGs (webfonts/sprites/JS bloat stripped) (~0.15 MB gzipped).
    - **Hugeicons Free** (`@hugeicons/core-free-icons@4.5.1`, MIT — *Stroke Rounded free tier only*): 6,038 unique SVGs compiled cleanly from ESM tuples (~1.43 MB gzipped).
  - Explicitly excluded **Wensity Icons** (non-MIT redistribution restriction) and **Hugeicons Pro** (commercial seat-based license).
  - Added cross-platform zero-dependency extractors (`scripts/get-icon.ps1` for Windows PowerShell 5.1+, `scripts/get-icon.sh` for macOS/Linux) supporting `list`, `search`, `get`, and single-pass `batch` extraction with strict path-traversal and color validation.
  - Added maintainer-only reproducible pack builder `scripts/build-icon-packs.mjs` pinned to exact npm SHA-512 integrity hashes with license/exclusion guards and deterministic POSIX `ustar` + gzip-9 packing.
  - Updated CI workflow (`.github/workflows/validate-plugin.yml`) to validate `assets/icons/manifest.json`, SHA-256 archive hashes, allowed licenses, exclusion guards, <= 20 MB archive budget, non-empty `.tsv` indexes, `tar -tzf` integrity, and `node --check scripts/build-icon-packs.mjs`.

### Changed

- **3-Tier Icon Source Order (`references/os-chrome-and-viz.md` §1, `design-languages/*.md`, `/design-ui`, `/design-explore`, `/design-states`, `/design-audit`, `/figcraft-setup`, `/figcraft-to-code`):**
  - Check FigCraft's native `icons.libraries` (`icons.insert`) first when already downloaded, automatically fall back to the 4 bundled offline packs (`scripts/get-icon.*` -> `vector.generate {svg}`) with OS-matched pack pairings and mandatory child-`VECTOR` `variable.bind`, and hand-author multi-path SVGs only if no pack matches.
  - Updated `/figcraft-help` to discover bundled offline icon packs dynamically from `assets/icons/manifest.json` (plus new `/figcraft-help icons` filter).
  - Added verbatim MIT/ISC notices for all 4 packs in `THIRD_PARTY_NOTICES.md` (Sections 6–9) and updated `README.md`, `plugin.json`, and `manifests/platform-matrix.json` to `v1.7.0` (while keeping `rules/design-standards.md` untouched at ~938 tokens).

## [1.6.0] - 2026-12-26

### Added

- **Native Animation Tab Timelines & Motion Tokens ([`references/motion-recipes.md`](references/motion-recipes.md), `/design-prototype`):**
  - Upgraded `/design-prototype` from click-only flows to full UI-matched motion across **both** FigCraft `0.21.0` engines: interactive screen/component transitions (`proto.*`) and custom Animation Tab keyframe timelines (`motion.*`) isolated on a dedicated **`03 - Motion Lab`** page (avoiding per-page timeline collisions and `t=0` offsets on production screens).
  - Added canonical **`"Motion"` variable collection** (`Default` vs. `Reduced` modes for `number` ms durations and `easing` tokens bound via `proto.interaction.bind`) plus reusable `Motion/*` Animation Styles (`style.create {type: "animation"}`).
  - Added verified recipes for `motion.timeline`, `motion.fromStates`, `motion.clip` style links, tagged `motion.keyframe` (`Scalar` / `Vec2` / `Color`) + `motion.keyframeEase`, `motion.export` (`json`, `css`, `gif`, `mp4`, `webm`, `svg`), and `file.exportPrototypeHtml`.
  - Auto-plans motion from the active OS design language + `MOTION_INTENSITY` dial and confirms a single Flow + Timeline plan table before mutating; keeps `motion.audio` strictly opt-in.
  - Updated `/figcraft-to-code` Step 3 to automatically export `motion.json` (and `motion.css` for web stacks) when `"Motion"` variables or a `03 - Motion Lab` page exist.
  - Updated `MOTION_INTENSITY` wording in `/figcraft-help`, `/design-explore`, and `/design-ui` to reflect `/design-prototype` usage alongside Phase 2 `/figcraft-to-code`.

### Changed

- **Always-On Token Overhead Reduction (`rules/design-standards.md` — −76.8%):**
  - Slimmed `rules/design-standards.md` from 104 lines / 16,178 chars (~4,045 tokens) to 21 lines / 3,752 chars (~938 tokens) by keeping only compact 1-line hard invariants (including the CI-required `1-Shot Mandatory Visual Self-QA Gate` and `8-Point Visual QA Checklist`) and moving verbose guidance verbatim with zero loss into single primary homes (`skills/design-ui/SKILL.md`, `references/os-chrome-and-viz.md`, `skills/design-explore/SKILL.md`, and `skills/design-audit/SKILL.md`).
- **Canonical iOS 27 & Stock Android 17 Status Bar Components (`references/os-chrome-and-viz.md`, `design-languages/*.md`, `/design-ui`, `/design-audit`, `/design-explore`, `/design-rtl`):**
  - Replaced placeholder comments and empty status-icon frames with render-verified FigCraft `0.21.0` reusable `component` definitions (built once on `00 - Design System`, instantiated at `(0, 0)` on every mobile screen, never centered via `spaceBetween`, and exempted from RTL mirroring).
  - **Apple iOS 27 (`Chrome/iOS-StatusBar`):** `402 × 54 pt` bar inside `62 pt` top safe area (iPhone 17 / 17 Pro / 18 Pro `402 × 874 pt` class), mathematically centered `125 × 37 pt` Dynamic Island (`x: 138.5, y: 11`), softer rounder 4 cellular bars, 3-band Wi-Fi SVG, and double-bezel capsule battery with right terminal pin.
  - **Stock Android 17 (`Chrome/Android-StatusBar`):** `412 × 36 dp` Material 3 Expressive bar (shared across Material 3 and One UI guides), bolder `14.5 sp` `600` clock, centered `18 × 18 dp` punch-hole (`x: 197, y: 9`), flipped **Cellular → Wi-Fi → Battery** order (4 chunkier bars, 3-segment angular-edge Wi-Fi, solid horizontal pill battery with right nub).
  - Added `/design-audit` checks for detached status bars, off-center cutouts, legacy pre-Android 16 vertical batteries/triangles/Wi-Fi-first order, missing `BatteryCap` nubs, and iOS 27 ↔ Android 17 leaks.
- **Rewritten `README.md`:** Simplified for everyday readers with a Before/After table, **global installation only** across multiple AI agent apps (Google Antigravity, Claude Code, OpenAI Codex CLI, Gemini CLI, and other MCP/`SKILL.md` agents), and a dedicated **Thank You & Open-Source Credits** section linking every upstream author's GitHub profile.

### Fixed

- Fixed `proto.interaction.add` schema bug in `/design-prototype` (`dest` now placed inside `action` instead of top-level alongside `action`).
- Fixed verified HTML prototype export command name to `file.exportPrototypeHtml`.
- Documented camelCase (`proto.*`) vs. PascalCase (`style.create` / `motion.keyframeEase`) easing casing rules and verified `textAlign`, `textAlignVertical: "middle"`, and `mainAlign: "max"` keys in `references/os-chrome-and-viz.md`.

### Removed

- Removed `CONTRIBUTING.md` (and removed it from `README.md` links and `.github/workflows/validate-plugin.yml` `required_files`).

## [1.5.1] - 2026-12-20

### Fixed

- **Mandatory Color Variable Binding (Zero Hardcoded Hex):** Added verified FigCraft `0.21.0` binding rules across `rules/design-standards.md`, `/design-ui`, `/design-explore`, `/design-states`, `/design-responsive`, `/design-rtl`, `/design-audit`, `references/os-chrome-and-viz.md` (new Section 0), and all 4 `design-languages/*.md` guides:
  - Use inline `{$var: "<token>"}` on `fill`, `stroke`, and `page.setBackground` for every frame, shape, text layer, vector, and component.
  - Documented the `0.21.0` array/gradient-stop trap (`fills: [...]` / `strokes: [...]` reject `{$var}`) and required immediate `variable.bind` on `fills/0/stops/<i>/color`, `fills/<i>/color`, `strokes/<i>/color`, and `effects/<i>/color` (plus `style.bind` on paint styles).
  - Documented the `icons.insert` trap (takes hex only and wraps child `VECTOR` layer(s) in a `FRAME`), requiring immediate `variable.bind` on every child `VECTOR`.
- **Light/Dark Variable Mode Hygiene & Dual-Mode Gate:**
  - Standardized the canonical `"Color"` collection with exact Title Case modes `["Light", "Dark"]` and documented FigCraft `0.21.0`'s silent fallback traps (omitting `"Dark"` in `values` fills Dark with `#000000`; passing a single `value` copies Light into Dark; mode names are case-sensitive).
  - Required explicit `ink/onAccent` foreground tokens for colored buttons/badges, derived `{alpha}` / `{mix}` tokens for mode-aware gradient scrims and translucent tints, and `>= 4.5:1` contrast verification for `ink/*` (including `ink/muted`) in both modes.
  - Added a mandatory pre-screenshot gate requiring `design.assert {rules: ["token.hardcoded-color"], failOn: "low"}` (`0` findings — `failOn: "high"` misses `low`-severity unbound colors), `color.contrast` checks in both `modes: {"Color": "Light"}` and `{"Color": "Dark"}`, `variable.list` sanity checks, and a Dark-mode `variable.setMode` visual check before restoring the default mode.
  - Updated `/design-tokens-sync` to audit mode casing, missing-mode `#000000` fallbacks, and unintended `Light == Dark` duplicates on export/import.

## [1.5.0] - 2026-12-19

### Removed

- **IBM Carbon Design System (v11):** Deleted `design-languages/ibm-carbon.md` and removed active Carbon references from `manifests/platform-matrix.json`, `references/os-chrome-and-viz.md`, `rules/design-standards.md`, `skills/design-audit/SKILL.md`, `skills/design-explore/SKILL.md`, `skills/design-responsive/SKILL.md`, `skills/design-ui/SKILL.md`, `skills/figcraft-help/SKILL.md`, and `README.md`.

### Added & Changed

- **Fluent 2 Mobile / Responsive Small Guidance (`design-languages/microsoft-fluent-2.md`):** Added an explicit mobile/responsive-small row (`402 x 874` / `390 x 844`, `y: 0` top bar, no desktop caption controls, `16px` card padding) plus Do/Don't checks for `Acrylic` timeline track sizing (`sizingH: "fill"`), beveled `strokeSides: [1, 1, 1.5, 1]` controls, `4px` selected row radius, consistent top bars, and stale layer names.
- **Platform Precision Guardrails (`apple-hig.md`, `google-material-3.md`, `samsung-one-ui.md`, `references/os-chrome-and-viz.md`):**
  - **Apple HIG:** Added precipitation `%` cues on rainy days, compass label/unit clearance (`>= 11pt`), `>= 72–74pt` city-card height for `32pt` temp + H/L stacks under `padding: [12, 16]`, synced `00 - Design System` `200`/`300` hero styles, and no trailing periods on short metric captions.
  - **Google Material 3:** Added `48dp` Filter Chip touch-height rule, explicit `rowTracks` / height math on `layout: "grid"` Bento tiles, foreground weather icons inside `star`/clover list badges (consistent corner radius), and full `Light`–`Heavy` legend endpoints.
  - **Samsung One UI:** Enforced uniform `cornerSmoothing: 0.8`, `20px` left-inset row hairlines, Viewing Header on every top-level screen (including Radar/Locations), crisp `⋮` (`MoreVert`) + uniform action icon sizes, Galaxy-style cellular indicators, multi-path weather icons + thick `8px` pill tracks, no unrelated `Wind · AQI` merging, and no template labels like `"Now Bar"`.
  - **OS Chrome & Viz Recipes:** Clarified Android cellular wedge vs. iOS stepped bars, `Light`–`Heavy` legend endpoints, and `sizingH: "fill"` timeline tracks.
- **Expanded 8-Point Self-QA & `/design-audit` Checks (`rules/design-standards.md`, `/design-ui`, `/design-audit`):** Added checks for horizontal pill/timeline overflow (`sum(children + gaps + pad) <= width`), vertical padding-box overflow, `layout: "grid"` empty `rowTracks` gap collapse, detached design systems (`0` instances / `0` bound variables), empty decorative list badges, stale button names, literal template-label copy leaks, cross-screen format drift (`68°F` vs `68°`, `"1 PM"` vs `"1PM"`), style-to-screen weight drift, and hollow `arc` gauge contrast false positives.

### Fixed & Documentation

- **`README.md`, `CONTRIBUTING.md`, & `plugin.json`:** Replaced `<owner>/figcraft-studio` placeholders with `ayhamshalabi/FigCraft_Studio` (keeping a CLI verification note on `agy plugin install`), corrected the `figcraft-cli mcp` headless-fallback rule, updated guide line-count ranges (`~160–190` in `README.md`, `~160–240` in `CONTRIBUTING.md`), expanded Key Capabilities (`design.assert` and new Self-QA checks), clarified Option 2 working-directory and `--force` flag order, documented the existing automation-root requirement and optional Phosphor/Bootstrap icon download in Prerequisites, added `--no-system-fonts` troubleshooting, added Updating & Uninstalling instructions, added `v1.5.0` label + `CHANGELOG.md`/`CONTRIBUTING.md` links, and added `author`, `homepage`, and `repository` to `plugin.json`.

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
