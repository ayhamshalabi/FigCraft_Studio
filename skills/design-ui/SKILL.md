---
name: design-ui
description: >-
  Core iterative UI/UX screen design and revision workflow in native FigCraft
  (storytold/figcraft). Use when the user runs /design-ui or asks to design,
  create, update, or iterate on app or web screens in FigCraft. Do not use for
  environment setup (/figcraft-setup), generating application code
  (/figcraft-to-code), or standalone JSON audits (/design-audit).
---

# Design UI (`/design-ui`)

Build and iteratively refine production-grade UI screens inside the live FigCraft desktop window (`figcraft-window` MCP) with non-destructive versioning, strict design-system foundations, and anti-slop craft.

---

## HARD PREREQUISITE — Non-Destructive Edit Workflow (READ FIRST ON EVERY REVISION)

Whenever the user asks to edit, tweak, or iterate on an **existing** screen or design:

1. **Duplicate First (`v1` -> `v2` -> `v3`...):** BEFORE modifying a single layer, duplicate the active version frame or page (`edit.duplicate`, `frame.addBeside`, or `page.duplicate`) so every prior version remains 100% intact.
2. **Add On-Canvas Changelog Note:** Place a compact changelog note frame directly above the new version artboard listing the version tag (`v2`, `v3`...) and a concise bullet summary of what changed.
3. **Prune Old Versions to `99 - Archive`:** Keep only the **2 to 3 most recent versions** on the active page. Move older versions to the `99 - Archive` page (`page.add` if needed) and **never read or inspect `99 - Archive`** unless the user explicitly asks.
4. **Milestone Snapshots & Save:** Call `file.saveVersion` (`{name, description}`) before major layout pivots and call `file.save` / `file.saveAs` before finishing your turn.

---

## Workflow A — New App or Website (Pre-Canvas Gate)

### Step 0 — Mandatory Pre-Brief Web Research Gate (New Designs Only)

Before drafting `DESIGN_BRIEF.md` for any **new** design, screen archetype, or design-language switch — **even when the user explicitly requests a company design language** (Apple HIG, Material 3, Fluent 2, Samsung One UI) — run **2–3 targeted web searches**:

1. **Current Official Spec Check:** Verify the latest official design guidelines and native component anatomy for the requested design language (e.g., official HIG Liquid Glass / Material 3 Expressive / WinUI 3 Fluent 2 / One UI docs) to prevent drift against the local preset.
2. **Real-World Domain Inspiration:** Search for real-world visual references of the exact app domain on that exact platform (e.g., native iOS Weather, Google Pixel Weather, native Windows 11 apps, Mobbin, or official platform showcases) to ground native chrome, material depth, typographic weight, and screen hierarchy in shipping apps.

> **Token-Saving Scope Rule:** Run this gate **only** for new designs, major visual direction resets, or design-language switches. **Skip** web research on minor incremental revisions (`v1 -> v2` spacing, color, copy, or polish tweaks in Workflow B) unless the user explicitly asks for fresh inspiration.

### Step 1 — Pre-Canvas Gate (`DESIGN_BRIEF.md`)

On any **new** app, website, or multi-screen product, **STOP before drawing the first layer** and present a concise brief (written to `DESIGN_BRIEF.md` in the workspace when appropriate):

- **Product & Audience:** 1-line Design Read (domain, audience, vibe).
- **Screens & Core Flow:** Ordered list of screens to build.
- **Target Viewport:** Primary frame dimensions (e.g., `390 x 844` iOS, `412 x 915` Android, `1440 x 900` WinUI 3/desktop).
- **Design Language:** Selected company preset from `design-languages/*.md` (loaded on demand only if requested) or custom grounded system. *(Available presets: `apple-hig`, `google-material-3`, `microsoft-fluent-2`, `samsung-one-ui` — check `design-languages/` for any extras.)*
- **Surface Intent Mode:** `Operate` | `Persuade` | `Read` | `Experience`.
- **Business-Type Aesthetic Fit:** Confirm calm/tactile vs. software/pro-tool visual posture.
- **Optional Steering Dials:** `DESIGN_VARIANCE` (1–10), `VISUAL_DENSITY` (1–10), `MOTION_INTENSITY` (1–10, recorded for Phase 2 `/figcraft-to-code` handoff).
- **Typography & Fallbacks:** Primary font + FigCraft bundled OFL fallback (`Inter`, `Roboto`, `Noto Sans`).
- **Inspiration & Platform Fidelity Notes (Required):**
  - 3–5 concrete visual takeaways distilled from Step 0 (exact native hardware/window chrome, domain-appropriate navigation topology confirming **no cross-OS wireframe copy-paste**, surface material/depth treatment, authentic typography weights, and micro-visualization idioms — plus key anti-patterns to avoid).
  - Planned **FigCraft 0.21.0 recipes** for this design (e.g., native `glass` vs. `backgroundBlur` vs. Mica + `1px` `strokeSides`, `cornerSmoothing`, `arc` gauges, `linearGradient` range bars, `star`/`polygon` shapes, `vector.generate {svg}` icons).
  - **Acceptance Criteria (3–5 testable checks):** Concrete pass conditions for this build (e.g., exact nav destinations, zero clipped metric labels, row-count parity, desktop viewport fill) verified once during Step 4's 1-shot Visual Self-QA Gate.
  - Sources consulted (2–3 official doc / real-world showcase references).

**Wait for explicit user sign-off on `DESIGN_BRIEF.md` before mutating a single node on the FigCraft canvas.**

### Step 2 — Build `00 - Design System` First

1. Create or select page `00 - Design System` (`page.add` / `page.rename`).
2. Use batched calls (`batch` / `command.batch`) to create:
   - Design review config (`design.configure {preset: "recommended", grid: 4, radii: [...], brand: [...]}` — use `grid: 4` when combining an 8px base grid with 4px micro-spacing so `4px`/`12px`/`20px` steps pass `spacing.off-grid`).
   - **Variable collections (`variable.createCollection`, `variable.create`):** Create canonical `"Color"` with exact Title Case modes `["Light", "Dark"]`, plus `Spacing` (8px grid / 4px sub-grid) and `Radius` (single Shape Consistency Lock scale). In `"Color"`, define `bg/*`, `border/*`, `ink/*` (**including `ink/onAccent`** for text/icons on colored buttons/badges — never reuse `bg/surface` or hardcoded `#FFFFFF` across modes), `accent/*`, status colors, and **derived alpha/mix tokens** (`{alpha: {variable: "bg/canvas", opacity: 0}}` / `{mix: {from, to, t}}`) for fade scrims, translucent tints, and overlays. **Always pass both `"Light"` and `"Dark"` values explicitly** (`values: {"Light": ..., "Dark": ...}`) — omitting `"Dark"` silently sets Dark to `#000000`, single `value` silently copies Light into Dark, and mode names are case-sensitive. Check `variable.list` immediately afterwards for accidental `#000000` fallbacks or duplicated `Light == Dark` entries, and verify `>= 4.5:1` contrast on every `ink/*` (including `ink/muted`) against `bg/canvas`, `bg/surface`, and `bg/subtle` in **both** modes.
   - **Typography scale & text styles (`style.create`):** When a `design-languages/*.md` preset is active, follow its **authentic optical sizes and weights** (`fontWeight` / `fontVariations` — e.g., `100`–`300` Thin/Light hero numerals on Apple HIG, Baseline + Emphasized roles on Material 3 Expressive, optical Semibold/Regular on Fluent 2, `features: {"tnum": true}` for tabular metrics). Apply a compact `<= 5` size ramp **only** to custom/unbranded screens.
   - **Paint styles (`style.bind`):** Bind every reusable paint style's color (`field: "fill"` / `"fills/<i>/color"` / `"fills/<i>/stops/<j>/color"`) to a `"Color"` variable so styles switch cleanly across Light and Dark modes.
   - **Distinct Icon Components First:** Check `icons.libraries` and use `icons.insert` if installed; **immediately bind each inserted icon's child `VECTOR` fill/stroke via `variable.bind`** (`icons.insert` takes hex only and puts vectors inside a wrapper frame). Otherwise draw crisp multi-path vector icons via `vector.generate {svg: "..."}` or `vector.create {path}` with `"fill": {"$var": "..."}` / `"stroke": {"$var": "..."}` (zero 1-primitive circles/squares). Arrange icon components at **`>= 88px` × `>= 68px` grid pitch** with concise names (`Sun`, `SunFill`, `Map`) so purple `❖` headers never collide.
   - **Core Reusable Components (`component.create`, `component.createSet`):** primary/secondary buttons, inputs, cards/list rows, top bar, bottom nav/sidebar, and status badges — **bind every fill, stroke, text color, and icon vector inside each component** to `"Color"` variables (`{$var: ...}` / `variable.bind`), never raw hex. Any navigation or list component containing an icon **must** expose `component.addProperty {type: "instanceSwap"}` bound to distinct icon components (or use distinct named SVG vector children per instance) so sibling destinations never display duplicate glyphs.
   - **`00 - Design System` Canvas Hygiene:** Leave **`>= 48px` vertical gap** between top-level section frames, **`>= 44px` clearance** between any section subtitle and a `component`/`componentSet` below it (accounting for FigCraft's `~20–24px` external labels), and label every color swatch with **token name + hex** (showing Light/Dark rows when both modes exist).
3. Verify font availability with `file.fontReport` if custom fonts are used.

### Step 3 — Construct Screens via Batched Commands

1. Create the active working page (e.g., `01 - App Screens`) and name top-level screen frames clearly with version tags (e.g., `v1 / Home`, `v1 / Detail`).
2. Construct each screen in **batched MCP calls** (`batch` / `command.batch`), instantiating components from `00 - Design System`, binding **every** fill, stroke, and text color to `"Color"` variables (**zero raw hex literals** matching or bypassing tokens — see `references/os-chrome-and-viz.md` Section 0), and applying the active preset's **FigCraft 0.21.0 Material & Geometry Recipes** (plus on-demand OS chrome & micro-viz snippets):
   - **Inline binding:** Pass `"fill": {"$var": "<token>"}`, `"stroke": {"$var": "<token>"}`, and `page.setBackground {color: {"$var": "<token>"}}` directly in `node.create` / `node.set` (covers frames, cards, shapes, **text layers**, **chart vectors**, dividers, pills, badges, and home indicators).
   - **Arrays, gradients & effects (`0.21.0` requirement):** `fills: [...]` / `strokes: [...]` and gradient `stops` reject `{$var: ...}` (`fills must be paints or colours`). Create gradients/multi-paints with literal placeholder stops, then immediately bind each stop/paint/effect color via `variable.bind {ids: [<id>], field: "fills/0/stops/<i>/color" | "fills/<i>/color" | "strokes/<i>/color" | "effects/<i>/color", variable: "<token>"}` (using derived `{alpha: ...}` variables for transparent scrim stops).
   - **Icons (`0.21.0` requirement):** After `icons.insert`, immediately bind every child `VECTOR` layer's `fill`/`stroke` via `variable.bind` (never only on the wrapper frame).
3. Enforce every craft rule:
   - Auto Layout (`layout.add` or `layout: "grid"`) on all structural containers — set explicit `rowTracks` (or `height >= row1 + rowGap + row2`) on 2D grids so tall Row 1 tiles never crush Row 2 gaps, size horizontal pill/timeline tracks with `sizingH: "fill"` so `sum(children + gaps + padding) <= parent.width`, and avoid fixed-width text overflow (`sizingH: "fill"` / `textAutoResize` + `text.fit {ids: [...], maxLines: 1, minSize: ..., orphans: true}` on compact metric values).
   - Distinct icon per nav destination, foreground glyphs inside decorative list badges, and micro-visualizations inside data/metric cards (no plain text-only metric boxes, empty pastel `star` shapes, or 2-oval map placeholders).
   - **Platform-First Topology:** Never clone one wireframe skeleton across multiple operating systems when building multi-language comparisons.
   - Semantic layer naming (`Header/TopBar`, `List/TransactionRow`, never `Frame 42` or stale button names like `Btn/HourlyChart` labeled `"Open Radar Map"`), plain-language domain copy (no literal template names like `"Now Bar"`, uniform units/city names/time spacing across screens, 2–4 word action+object CTAs, zero Lorem Ipsum, zero AI-slop buzzwords like *Elevate*/*Seamless*, absolute dates after 1 week, proper pluralization), and eased multi-stop fade gradients where overlays blend into backdrops.
   - **Font-Conflict Precedence Rule:** Company design-language specs (`design-languages/*.md`), user-requested fonts, and cross-OS fallbacks (`Inter`, `Roboto`, `Noto Sans`) strictly override Taste Skill's legacy `Inter` ban; all other anti-slop rules still apply in full.
   - **Anti-Slop Checks:** No nested card-in-card clutter (including bordered/filled hourly tiles inside a bordered/filled card), no lazy 3-equal-card rows, no decorative kicker pills, no gradient headings, no one-sided colored accent bars on rounded boxes, no emoji-as-icons, no Lila Rule AI-purple glow, no skipped heading levels.

### Step 4 — 1-Shot Mandatory Visual Self-QA Gate (`v1` & Major Layouts Only)

1. **Zero-Hardcoded-Color & Dual-Mode Gate (Run Before Screenshot):**
   - Run `design.assert {ids: [<ds_and_screen_ids>], rules: ["token.hardcoded-color"], failOn: "low"}` — must return **0** findings (`failOn: "high"` skips `low`-severity unbound colors!).
   - Run `design.assert {ids: [<screen_ids>], rules: ["color.contrast"], modes: {"Color": "Light"}, failOn: "high"}` AND `design.assert {ids: [<screen_ids>], rules: ["color.contrast"], modes: {"Color": "Dark"}, failOn: "high"}` — both modes must pass cleanly (inspect any hollow `arc` gauge bbox false positive separately).
   - Verify `variable.list` shows exact `"Color"` modes `["Light", "Dark"]` with zero accidental `#000000` missing-mode fallbacks and zero unintended `Light == Dark` duplicates.
2. Invoke `screenshot` **once** per newly built screen (or one composite overview screenshot of the working page) **plus 1 composite screenshot of `00 - Design System`** before declaring the `v1` build complete. Temporarily toggle `variable.setMode {ids: [<working_page_or_screen_ids>], collection: "Color", mode: "Dark"}` to confirm Dark mode switches cleanly (no dark-on-dark text, stuck-light cards/nav pills, or cream fade scrims), then **restore the intended default mode** (`"Light"` unless Dark was requested) before saving.
3. Visually inspect against the **8-Point Visual QA Checklist**:
   1. **Zero text clipping, padding overflow, or timeline crowding** (check wide values such as `"4 Moderate"`, stacked city temps vs `height - topPad - bottomPad`, and horizontal pill/timeline `sum(children + gaps + padding) <= parent.width`).
   2. **Distinct, semantically accurate icon** on every navigation item, tab, card, and decorative list badge (zero repeated House/dot icons or empty pastel `star`/circle badges).
   3. **Real multi-path icon & micro-viz craft** (zero 1-primitive circles/squares, preserved inner cutouts on filled active icons, crisp gauges/bars/curves, full `Light`–`Heavy` map legends, layered radar/map contours).
   4. **Authentic surface, material depth & theme switching** (real `glass` / `backgroundBlur` / Mica + `1px` `strokeSides` / tonal stepping; `00 - Design System` components/variables actually bound with **0** `token.hardcoded-color` findings; **both `Light` and `Dark` modes switch cleanly** including scrims, icons, text, and floating chrome; zero muddy flat boxes or card-in-card nesting).
   5. **Balanced viewport density** (no large dead empty bottom/right voids on desktop frames and consistent `y: 0` top-bar framing on mobile).
   6. **True native OS feel & cross-screen consistency** (platform-specific topology, authentic display weights, consistent units/city naming/time spacing across screens, zero template-label leaks like `"Now Bar"`, zero cross-OS chrome leaks).
   7. **`00 - Design System` canvas hygiene** (zero colliding `❖` component titles or gray top-level frame labels, `>= 48px` section gaps, `>= 44px` clearance above components, labeled color swatches with token names + hex codes, and text style weights synced to rendered screens).
   8. **Data-copy parity, chart/grid alignment & sibling baseline alignment** (rendered list/row counts match titles like `7-DAY FORECAST`, `layout: "grid"` sets explicit `rowTracks` / preserves full row gaps, sparkline/curve points sit directly over each column label center X, `>= 12px` clearance between text and adjacent badges/gauges, and sibling cards in a horizontal row share equal heights and aligned footer baselines).
4. If any check fails, apply **at most 1 bounded batched fix pass** (`batch` / `command.batch`).
5. Save a milestone snapshot (`file.saveVersion {name: "v1 - Initial Screens"}`) and save the `.figcraft` file (`file.save` / `file.saveAs`).

---

## Workflow B — Iterative Revisions (`v2`, `v3`...)

1. **Skip Web Research & Screenshots on Minor Edits:** Do **not** run Step 0 web searches or Step 4 `screenshot` calls for incremental `v1 -> v2` spacing, color, copy, or alignment tweaks unless the user explicitly asks for *"render preview"*, *"visual check"*, fresh inspiration, or a major layout pivot / design-language switch.
2. Execute the **Hard Prerequisite** above first (duplicate artboard -> add on-canvas changelog note -> prune >3 versions to `99 - Archive`).
3. Inspect **only** the target frame ID (`get_node`) rather than dumping the entire document.
4. Apply all requested edits in **one bounded batched pass** (`batch` / `command.batch`), keeping all new/modified fills, strokes, and text colors bound to `"Color"` variables (`{$var: ...}` / `variable.bind` — never raw hex) and re-checking `design.assert {ids: [<edited_ids>], rules: ["token.hardcoded-color"], failOn: "low"}` plus `Light`/`Dark` `color.contrast`.
5. Save (`file.saveVersion` on major pivots + `file.save`) and report the updated frame IDs and changelog summary to the user.

---

**Next-Step Hint (End of Completed Pass):** After saving a completed design pass, append a single line: *"Next step: run `/design-states`, `/design-rtl`, `/design-prototype`, or `/design-audit` when ready—or `/figcraft-help` for all commands and presets."*
