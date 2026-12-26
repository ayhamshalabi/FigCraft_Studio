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

## 0. Pre-Flight MCP Connection Guard

Before invoking any FigCraft MCP tool (`inspect_document`, `create_node`, `batch`, `open_file`, `save_file`, etc.):

- Verify that `figcraft-window` is connected in the current session.
- **If `figcraft-window` is not connected (or the first check reports the server is unavailable/not registered):** **STOP immediately** — do **not** proceed with raw MCP calls or emit raw tool-routing errors. Tell the user clearly:
  > FigCraft MCP (`figcraft-window`) is not connected yet. Run `/figcraft-setup` once to register `figcraft-window` in your global `~/.gemini/config/mcp_config.json`, reload MCP Servers, and retry.
- If `figcraft-window` rejects a call due to an automation-root mismatch with the open FigCraft window, stop and direct the user to run `/figcraft-setup` to align their concrete roots in global `~/.gemini/config/mcp_config.json`.

---

## HARD PREREQUISITE — Non-Destructive Edit Workflow (READ FIRST ON EVERY REVISION)

Whenever the user asks to edit, tweak, or iterate on an **existing** screen or design:

1. **Duplicate First (`v1` -> `v2` -> `v3`...):** BEFORE modifying a single layer, duplicate the active version frame or page (`edit.duplicate`, `frame.addBeside`, or `page.duplicate`) so every prior version remains 100% intact for side-by-side comparison.
2. **Add On-Canvas Changelog Note:** Place a compact changelog note frame directly above the new version artboard summarizing the version number, date/pass, and bullet list of what changed from the previous version.
3. **Prune Old Versions to `99 - Archive`:** Keep only the **2 to 3 most recent versions** on the active working page so the canvas stays fast and uncluttered. When a 4th version is created, move the oldest version(s) to a dedicated page named `99 - Archive` (`page.add` if absent). **Strict Read Ban:** You are **explicitly forbidden** from reading, traversing, auditing, or inspecting any node inside `99 - Archive` unless the user explicitly asks to inspect or restore an archived version.
4. **Hybrid Milestone Snapshots & Save:** Before major layout pivots, structural refactors, or handoff readiness, call `file.saveVersion` (`{name, description}`) to record a named snapshot in FigCraft's native version history (enabling `version.list` and `version.compare`), and call `file.save` / `file.saveAs` before declaring any design task finished.

---

## Workflow A — New App or Website (Pre-Canvas Gate)

### Step 0 — Mandatory Pre-Brief Research & On-Demand Craft Playbooks (New Designs Only)

Before drafting `DESIGN_BRIEF.md` for any **new** design, screen archetype, or design-language switch — **even when the user explicitly requests a company design language** (Apple HIG, Material 3, Fluent 2, Samsung One UI):

1. **Load on-demand craft references** (Workflow A new `v1` builds & major resets only — skip on minor `v1 -> v2` tweaks):
   - [`references/taste-craft.md`](../../references/taste-craft.md) (archetype playbooks, dials, layout rhythm, heroes, cards/panels, OKLCH calibration, typography, media, drawn objects/mascots, §10 mechanical audit)
   - [`references/impeccable-craft.md`](../../references/impeccable-craft.md) (visual-world derivation, mode rules, craft disciplines, §7 steering playbooks for `bolder`/`quieter`/`distill`/`delight`/`clarify`/`polish`)
   - [`references/visual-microcraft.md`](../../references/visual-microcraft.md) (§1–§5 static micro-craft, Apple static surfaces/type/foundations, research discipline, taste-capture)
   - [`references/copy-and-qa.md`](../../references/copy-and-qa.md) (§1–§3 Voice Card, registers, hero forms, copy tells; §6 honest acceptance gates & 4-pass discipline)
   - [`references/illustration-styles.md`](../../references/illustration-styles.md) *(only when adding spot/onboarding/empty-state SVG illustrations — pick 1 style pack from `assets/illustration-styles/`)*
   - [`references/platform-specs/`](../../references/platform-specs/web-wcag.md) *(load **only** the matching target platform when designing beyond phone: `ipados.md`, `macos.md`, `watchos.md`, `visionos.md`, `tvos.md`, or `web-wcag.md` for WCAG 2.2 web)*
   - **Optional Offline Domain Lookup (`assets/design-data/`):** For fresh custom domains, run `scripts/get-style.ps1 brief -Query "<domain>"` (Windows) or `scripts/get-style.sh brief --query "<domain>"` (macOS/Linux) — plus targeted `search -Domain charts|landing|ux-guidelines|app-interface` queries when helpful — to ground palette polarity, style, font pairing, and chart/UX choices offline. Honor any `fontWarning` flag under the Strict Font Rule.
2. **Run 2–3 targeted web searches:**
   - **Current Official Spec Check:** Verify the latest official design guidelines and native component anatomy for the requested design language (e.g., official HIG Liquid Glass / Material 3 Expressive / WinUI 3 Fluent 2 / One UI docs) to prevent drift against the local preset.
   - **Real-World Domain Inspiration:** Search for real-world visual references of the exact app domain on that exact platform (plus 1 cross-domain reference per `references/visual-microcraft.md` §4) to ground native chrome, material depth, typographic weight, and screen hierarchy in shipping apps.

> **Token-Saving Scope Rule:** Run this gate **only** for new designs, major visual direction resets, or design-language switches. **Skip** web research and full playbook reloads on minor incremental revisions (`v1 -> v2` spacing, color, copy, or polish tweaks in Workflow B) unless the user explicitly asks for fresh inspiration or invokes an explicit steering cue (`bolder`, `quieter`, `distill`, `delight`, `clarify`, `polish`).

### Step 1 — Pre-Canvas Gate (`DESIGN_BRIEF.md`)

On any **new** app, website, or multi-screen product, **STOP before drawing the first layer** and present a concise brief (written to `DESIGN_BRIEF.md` in the workspace when appropriate):

- **Product & Audience:** Before drawing a new screen, state a concise **1-line Design Read** identifying the screen type, audience, surface intent mode, and aesthetic family.
- **Screens & Core Flow:** Ordered list of screens to build.
- **Target Viewport:** Primary frame dimensions (e.g., `402 x 874` iOS 27, `412 x 915` Android 17, `1440 x 900` WinUI 3/desktop).
- **Design Language:** Selected company preset from `design-languages/*.md` (loaded on demand only if requested) or custom grounded system. *(Available presets: `apple-hig`, `google-material-3`, `microsoft-fluent-2`, `samsung-one-ui` — check `design-languages/` for any extras.)*
- **Surface Intent Mode:** Classify every screen into one primary job before laying out content:
  - `Operate` — apps, dashboards, productivity tools, settings (scanability, hierarchy, and native ergonomics first).
  - `Persuade` — landing pages, pricing, onboarding conversion (focused narrative, clear primary CTA).
  - `Read` — documentation, articles, long-form content (comfortable line length, strong typographic rhythm).
  - `Experience` — portfolios, galleries, editorial showcases (visual pacing, generous negative space).
- **Business-Type Aesthetic Fit (Business-Type Matching):**
  - Cafes, restaurants, retail shops, studios, hospitality, clinics, and everyday physical services MUST stay calm and grounded: clean imagery/photo zones, flat tactile color surfaces, warm or neutral backgrounds, and crisp typography.
  - Reserve dark glassmorphism, neon glows, heavy dark-mode backdrops, or shader-inspired accents strictly for software, developer tools, creative pro tools, or gaming apps—unless the user explicitly asks for them.
- **Optional Steering Dials:** `DESIGN_VARIANCE` (1–10), `VISUAL_DENSITY` (1–10), `MOTION_INTENSITY` (1–10, passed to `/design-prototype` and Phase 2 `/figcraft-to-code` handoff).
- **Typography & Fallbacks:** Primary font + bundled OFL fallback per **Cross-OS Font Parity** in Step 2.
- **Inspiration & Platform Fidelity Notes (Required):**
  - 3–5 concrete visual takeaways distilled from Step 0 (exact native hardware/window chrome, domain-appropriate navigation topology confirming **no cross-OS wireframe copy-paste**, surface material/depth treatment, authentic typography weights, and micro-visualization idioms — plus key anti-patterns to avoid).
  - Planned **FigCraft 0.21.0 recipes** for this design (e.g., native `glass` vs. `backgroundBlur` vs. Mica + `1px` `strokeSides`, `cornerSmoothing`, `arc` gauges, `linearGradient` range bars, `star`/`polygon` shapes, `vector.generate {svg}` icons).
  - **Acceptance Criteria (3–5 testable checks):** Concrete, observable pass conditions that can genuinely fail (following `references/copy-and-qa.md` §6 — e.g., exact nav destinations, zero clipped metric labels, row-count parity, desktop viewport fill, negative controls on absence checks) verified during Step 4's 1-shot Visual Self-QA Gate.
  - Sources consulted (2–3 official doc / real-world showcase references).

**Wait for explicit user sign-off on `DESIGN_BRIEF.md` before mutating a single node on the FigCraft canvas.**

### Step 2 — Build `00 - Design System` First

1. Create or select page `00 - Design System` (`page.add` / `page.rename`).
2. Use batched calls (`batch` / `command.batch`) to create:
   - Design review config (`design.configure {preset: "recommended", grid: 4, radii: [...], brand: [...]}` — use `grid: 4` when combining an 8px base grid with 4px micro-spacing so `4px`/`12px`/`20px` steps pass `spacing.off-grid`).
   - **Variable collections (`variable.createCollection`, `variable.addMode`, `variable.create`):** Create canonical `"Color"` with exact Title Case modes `["Light", "Dark"]`, plus `Spacing` (8px grid / 4px sub-grid) and `Radius` (single Shape Consistency Lock scale). In `"Color"`, define `bg/*`, `border/*`, `ink/*` (**including `ink/onAccent`** for text/icons on colored buttons/badges — never reuse `bg/surface` or hardcoded `#FFFFFF` across modes), `accent/*`, status colors, and **derived alpha/mix tokens** (`{alpha: {variable: "bg/canvas", opacity: 0}}` / `{mix: {from, to, t}}`) for fade scrims, translucent tints, glows, and overlays. See `references/os-chrome-and-viz.md` Section 0 for the exact FigCraft `0.21.0` binding traps (`["Light", "Dark"]` `#000000` fallback, `fills: [...]` arrays, gradient `stops`, and `icons.insert` child `VECTOR` binding). Check `variable.list` immediately afterwards for accidental `#000000` fallbacks or duplicated `Light == Dark` entries, and verify `>= 4.5:1` contrast on every `ink/*` and accent text token (including `ink/muted`) against `bg/canvas`, `bg/surface`, and `bg/subtle` in **both** modes.
   - **Typography scale & text styles (`style.create`):** Define Display, Headline, Title, Body, Label, and Caption text styles. When a `design-languages/*.md` preset is active, follow its **authentic optical sizes and weights** (`fontWeight` / `fontVariations` — e.g., `100`–`300` Thin/Light hero numerals on Apple HIG, Baseline + Emphasized roles on Material 3 Expressive, optical Semibold/Regular on Fluent 2, `features: {"tnum": true}` for tabular metrics). Apply a compact `<= 5` size ramp **only** to custom/unbranded screens.
   - **Paint styles (`style.bind`):** Bind every reusable paint style's color (`field: "fill"` / `"fills/<i>/color"` / `"fills/<i>/stops/<j>/color"`) to a `"Color"` variable so styles switch cleanly across Light and Dark modes.
   - **Distinct Icon Components First:** Follow `references/os-chrome-and-viz.md` Section 1 (`icons.libraries` -> `icons.insert` if downloaded in FigCraft; otherwise extract offline from the 4 bundled packs in `assets/icons/` — `phosphor`, `tabler`, `lucide`, `hugeicons-free` — via `scripts/get-icon.ps1` / `scripts/get-icon.sh` -> `vector.generate {svg}`, with immediate child `VECTOR` `variable.bind`; hand-authored multi-path SVG only if no pack icon matches). Arrange icon components at **`>= 88px` horizontal × `>= 68px` vertical grid pitch** with concise names (`Sun`, `SunFill`, `Map`) so purple `❖` headers never truncate/collide into `❖ Ic... ❖ Ic...`.
   - **Core Reusable Components (`component.create`, `component.createSet`):** primary/secondary buttons, inputs, cards/list rows, top bar, bottom nav/sidebar, status badges, and — for mobile apps — **one canonical status bar component** built verbatim from `references/os-chrome-and-viz.md` §2A (`Chrome/iOS-StatusBar`) or §2B (`Chrome/Android-StatusBar`, stock AOSP/Pixel used for all Android guides including One UI). Instantiate them on screens instead of drawing detached one-off shapes, and **bind every fill, stroke, text color, and icon vector inside each component** to `"Color"` variables (`{$var: ...}` / `variable.bind`), never raw hex (except the physical `#000000` camera cutout, or an intentional `hardware/cutout` token). Any navigation or list component containing an icon **must** expose `component.addProperty {type: "instanceSwap"}` bound to distinct icon components (or use distinct named SVG vector children per instance); shipping identical glyphs across sibling destinations is a hard defect.
   - **`00 - Design System` Canvas-Chrome Spacing Spec:** FigCraft draws a `~20–24px` external label above every top-level frame and a purple `❖ Name` label above every `component` / `componentSet`. Leave **`>= 48px` vertical gap** between top-level section frames (`DS/Header`, `DS/Typography`, `DS/ColorTokens`, `DS/Icons`, `DS/Components`), **`>= 44px` vertical clearance** between a section's header/subtitle and the top edge of any `component` or `componentSet` below it so purple `❖` labels never collide with headings, and label every color swatch with **token name + hex code** (showing Light/Dark rows when both modes exist).
3. **Cross-OS Font Parity (Strict Font Rule):** **Never default to `Inter`** (`Inter Tight`, `Inter Display` included) — select expressive, brief-fitting typefaces per `references/taste-craft.md` §6 and `references/impeccable-craft.md` §2 (or the active `design-languages/*.md` preset). Use `Inter`, `Roboto`, `Noto Sans`, `Noto Sans Arabic`, or `Liberation Mono` **only** when explicitly requested or strictly as missing-OS-font fallbacks when OS-locked fonts (`SF Pro`, `Segoe UI Variable`, `SamsungOne`) are unavailable on the host machine. Run `file.fontReport` when auditing font availability.

### Step 3 — Construct Screens via Batched Commands

1. Create the active working page (e.g., `01 - App Screens`) and name top-level screen frames clearly with version tags (e.g., `v1 / Home`, `v1 / Detail`).
2. Construct each screen in **batched MCP calls** (`batch` / `command.batch`), instantiating components from `00 - Design System`, binding **every** fill, stroke, and text color to `"Color"` variables (**zero raw hex literals** matching or bypassing tokens — see `references/os-chrome-and-viz.md` Section 0), and applying the active preset's **FigCraft 0.21.0 Material & Geometry Recipes** (plus on-demand OS chrome & micro-viz snippets):
   - **Inline binding:** Pass `"fill": {"$var": "<token>"}`, `"stroke": {"$var": "<token>"}`, and `page.setBackground {color: {"$var": "<token>"}}` directly in `node.create` / `node.set` (covers frames, cards, shapes, **text layers**, **chart vectors**, dividers, pills, badges, and home indicators).
   - **Arrays, gradients & effects (`0.21.0` requirement):** `fills: [...]` / `strokes: [...]` and gradient `stops` reject `{$var: ...}` (`fills must be paints or colours`). Create gradients/multi-paints with literal placeholder stops, then immediately bind each stop/paint/effect color via `variable.bind {ids: [<id>], field: "fills/0/stops/<i>/color" | "fills/<i>/color" | "strokes/<i>/color" | "effects/<i>/color", variable: "<token>"}` (using derived `{alpha: ...}` variables for transparent scrim stops).
   - **Icons (`0.21.0` requirement):** After `icons.insert` or `vector.generate {svg}` (from bundled offline packs via `scripts/get-icon.*`), immediately bind every child `VECTOR` layer's `fill`/`stroke` via `variable.bind` (never only on the wrapper frame).
3. Enforce every craft rule:
   - **Component-First & Auto Layout:** Apply Auto Layout (`layout.add` or `layout: "grid"`) to all structural containers (headers, stacks, Bento grids, cards, lists, button internals, modals) with explicit padding, gap, and resizing rules so screens resize cleanly without overlapping or clipping text — set explicit `rowTracks` (or `height >= row1 + rowGap + row2`) on 2D grids so tall Row 1 tiles never crush Row 2 gaps, size horizontal pill/timeline tracks with `sizingH: "fill"` so `sum(children + gaps + padding) <= parent.width`, and avoid fixed-width text overflow (`sizingH: "fill"` / `textAutoResize` + `text.fit {ids: [...], maxLines: 1, minSize: ..., orphans: true}` on compact metric values).
   - **Canonical Mobile Status Bar Instance:** Place an **instance** of `00 - Design System`'s `Chrome/iOS-StatusBar` (§2A) or `Chrome/Android-StatusBar` (§2B) at `(x: 0, y: 0)` on every mobile screen. Never redraw status bar icons per screen, never improvise signal/Wi-Fi/battery shapes, and never center the Dynamic Island or punch-hole cutout using `spaceBetween`.
   - **Icons & Micro-Visualizations:** Distinct icon per nav destination, foreground glyphs inside decorative list badges, and **Domain Micro-Visualizations** inside data/metric cards (see `references/os-chrome-and-viz.md` Sections 1 & 3 — no plain text-only metric boxes, empty pastel `star` shapes, or 2-oval map placeholders).
   - **Platform-First Information Architecture Rule:** **Never copy one wireframe skeleton across multiple operating systems** (`"1 wireframe, 3 skins"`). When targeting or comparing company design languages (`design-languages/*.md`), the navigation model, layout topology, widget geometry, and micro-visualization style must follow each OS's native archetype (e.g., Apple Weather minimal bottom toolbar vs. multi-tab floating capsule; Material 3 Expressive asymmetric Bento + organic shapes; Fluent 2 desktop atmospheric hero + multi-column grid filling the viewport with zero dead voids).
   - **Semantic Layer Naming:** Every frame, group, and component must have a clear hierarchical name (`Header/NavBar`, `Card/DrinkItem`, `Button/PrimaryCTA`) — never leave default `Frame 42` or `Rectangle 7` names, or stale button names like `Btn/HourlyChart` labeled `"Open Radar Map"`.
   - **Realistic, Plain-Language Domain Copy Only:** Zero Lorem Ipsum, zero `"Card Title 1"`, zero placeholder `"John Doe"`, zero literal component/template names leaking into rendered UI copy (e.g., `"Now Bar"`, `"Tab Bar"`, `"FAB"`), and zero AI-slop buzzwords (*Elevate*, *Seamless*, *Unleash*, *Revolutionize*). Write concise, plain-language copy naming the action and object on controls (`2–4` words, e.g., *"Send invoice"*), keep location names/units/time spacing uniform across sibling screens (e.g., `68°F` vs `68°`, `"1 PM"` vs `"1PM"`), switch relative timestamps to absolute dates after 1 week, and use accurate pluralization (`"1 member"`, not `"1 members"`).
   - **Visual & Typographic Micro-Craft:** Use eased multi-stop gradients (intermediate stops along an ease curve) on atmospheric/overlay fades so gradients never show a hard edge; tighten tracking (`-0.02em`) on large display headings unless the active OS preset defines its own tracking; enable `tnum` on dynamic numeric columns/KPIs (see `references/code-polish-checklist.md` §4 for Phase 2 CSS equivalents and the `"340 days ago"` relative-date example).
   - **Strict Font Rule:** Follow `references/taste-craft.md` §6 and `references/impeccable-craft.md` §2 — **never default to `Inter`** (`Inter Tight`, `Inter Display` included) unless explicitly requested by the user or strictly used as a missing-OS-font fallback (`SF Pro`, `Segoe UI Variable`, `SamsungOne`). Explicit company design-language specs (`design-languages/*.md`) and user-requested fonts always win; avoid overused training-data font defaults unless justified by the brief or pinned brand identity.
   - **Anti-Slop Bans & Copy Craft:** Follow the full craft checklists in `references/taste-craft.md` (§4–§10), `references/impeccable-craft.md` (§3, §5–§6), and `references/copy-and-qa.md` (§1–§3): no nested card-in-card clutter (incl. hourly strips wrapping mini-cards inside a bordered card), no lazy 3-equal-card rows when hierarchy differs, no repetitive icon+heading+paragraph card grids, no kicker/eyebrow pills above headings, no gradient text on headers, no one-sided colored accent bars on rounded cards, no emoji as UI icons, **Lila Rule** (no unrequested AI-purple glow/violet gradients), **Shape Consistency Lock** (one documented radius scale per project), no skipped heading levels (`H1` -> `H3`), and zero em-dashes/AI-slop tells in rendered copy.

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
4. If any check fails, apply **at most 1 bounded batched fix pass** (`batch` / `command.batch`). Stop once the defect list is resolved and let the user inspect live in the FigCraft window.
5. Save a milestone snapshot (`file.saveVersion {name: "v1 - Initial Screens"}`) and save the `.figcraft` file (`file.save` / `file.saveAs`).

---

## Workflow B — Iterative Revisions (`v2`, `v3`...)

1. **Skip Full Playbooks, Web Research & Screenshots on Minor Edits:** Do **not** run Step 0 web searches, reload full `taste-craft.md`/`impeccable-craft.md` playbooks, or run Step 4 `screenshot` calls for incremental `v1 -> v2` spacing, color, copy, or small polish tweaks unless the user explicitly asks for *"render preview"*, *"visual check"*, fresh inspiration, a major layout pivot / design-language switch, or an explicit steering cue (`bolder`, `quieter`, `distill`, `delight`, `clarify`, `polish` → load **only** `references/impeccable-craft.md` §7).
2. Execute the **Hard Prerequisite** above first (duplicate artboard -> add on-canvas changelog note -> prune >3 versions to `99 - Archive`).
3. **Scoped Reads Only:** Track top-level frame IDs and inspect targeted subtrees (`get_node` / scoped `inspect_document`) — avoid whole-document tree dumps (>10 KiB) when only a single screen or component is being edited.
4. Apply all requested edits in **one bounded batched pass** (`batch` / `command.batch`), keeping all new/modified fills, strokes, and text colors bound to `"Color"` variables (`{$var: ...}` / `variable.bind` — never raw hex) and re-checking `design.assert {ids: [<edited_ids>], rules: ["token.hardcoded-color"], failOn: "low"}` plus `Light`/`Dark` `color.contrast`.
5. Save (`file.saveVersion` on major pivots + `file.save`) and report the updated frame IDs and changelog summary to the user.

---

**Next-Step Hint (End of Completed Pass):** After saving a completed design pass, append a single line: *"Next step: run `/design-states`, `/design-rtl`, `/design-prototype`, or `/design-audit` when ready—or `/figcraft-help` for all commands and presets."*
