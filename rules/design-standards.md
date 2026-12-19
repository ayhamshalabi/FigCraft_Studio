# FigCraft Studio — Global Design Standards

> **Activation Scope (Strict Boundary):** These guidelines apply **strictly** to UI/UX design tasks, `.figcraft` documents, and `/design-*` or `/figcraft-*` workflows executed in native FigCraft (`storytold/figcraft`) via the `figcraft-window` MCP server (`--when-closed headless` handles closed-app fallback automatically). **Remain completely dormant during unrelated coding, debugging, DevOps, data, or backend tasks** — never apply canvas versioning, design-system creation, or FigCraft MCP checks to non-UI work.

---

## 0. Pre-Flight MCP Connection Guard

Before invoking any FigCraft MCP tool (`inspect_document`, `create_node`, `batch`, `open_file`, `save_file`, etc.):

- Verify that `figcraft-window` is connected in the current session.
- **If `figcraft-window` is not connected (or the first check reports the server is unavailable/not registered):** **STOP immediately** — do **not** proceed with raw MCP calls or emit raw tool-routing errors. Tell the user clearly:
  > FigCraft MCP (`figcraft-window`) is not connected yet. Run `/figcraft-setup` once to register `figcraft-window` in your global `~/.gemini/config/mcp_config.json`, reload MCP Servers, and retry.
- If `figcraft-window` rejects a call due to an automation-root mismatch with the open FigCraft window, stop and direct the user to run `/figcraft-setup` to align their concrete roots in global `~/.gemini/config/mcp_config.json`.

---

## 1. Hard Prerequisite — Non-Destructive Version Copying

Before mutating any existing design or screen requested by the user:

1. **Duplicate First (`v1` -> `v2` -> `v3`...):** Step 1 before any edit is duplicating the current version artboard/page inside the same `.figcraft` document (`edit.duplicate`, `frame.addBeside`, or `page.duplicate`). Leave every prior version completely untouched so the user can compare revisions side-by-side.
2. **On-Canvas Changelog Note:** Place a compact changelog note frame directly above the new version artboard summarizing the version number, date/pass, and bullet list of what changed from the previous version.
3. **Hybrid Milestone Snapshots:** Before major layout pivots, structural refactors, or handoff readiness, call `file.saveVersion` (`{name, description}`) to record a named snapshot in FigCraft's native version history (enabling `version.list` and `version.compare`).

---

## 2. `99 - Archive` Pruning Rule

- Keep only the **2 to 3 most recent versions** on the active working page so the canvas stays fast and uncluttered.
- When a 4th version is created, move the oldest version(s) to a dedicated page named `99 - Archive` (create it via `page.add` if absent).
- **Strict Read Ban:** You are **explicitly forbidden** from reading, traversing, auditing, or inspecting any node inside `99 - Archive` unless the user explicitly asks to inspect or restore an archived version.

---

## 3. `00 - Design System` First

Before constructing any application or website screens:

1. Create or verify the `00 - Design System` page first.
2. Define structured variable collections (`variable.createCollection`, `variable.addMode`, `variable.create`) for:
   - **Color tokens (`"Color"` collection, exact modes `["Light", "Dark"]`):** surfaces, text/on-surface (`ink/*`), **`ink/onAccent`** (dedicated foreground ink for filled buttons/badges — never reuse `bg/surface` or hardcoded `#FFFFFF` across modes), primary/accent, borders/outlines, semantic status colors, and **derived alpha/mix tokens** (`{alpha: {variable: "bg/canvas", opacity: 0}}` / `{mix: {from, to, t}}`) for gradient fade scrims, translucent tints, glows, and overlays. **FigCraft `0.21.0` safety:** ALWAYS pass explicit **both** modes (`values: {"Light": ..., "Dark": ...}`) using exact Title Case mode names — omitting `"Dark"` silently fills Dark with solid **`#000000`**, passing a single `value` silently copies Light into Dark, and mode names are case-sensitive. Verify `>= 4.5:1` contrast for every `ink/*` and accent text token (including `ink/muted`) against `bg/canvas`, `bg/surface`, and `bg/subtle` in **both** modes.
   - **Typography scale:** Display, Headline, Title, Body, Label, and Caption text styles (`style.create`).
   - **Spacing & Radius tokens:** Strict 8px base grid (4px sub-grid for micro-spacing/icon alignment) and a single documented corner-radius scale.
3. **Mandatory Color Variable Binding (Zero Hardcoded Hex):** Every fill, stroke, and text color across `00 - Design System` components, paint styles (`style.bind`), and screen layers **must** reference its `Color` variable instead of a raw hex literal:
   - Use `"fill": {"$var": "<token>"}`, `"stroke": {"$var": "<token>"}`, and `page.setBackground {color: {"$var": "<token>"}}` directly inside `node.create` / `node.set`.
   - **FigCraft `0.21.0` trap — arrays & gradient stops:** `fills: [...]` / `strokes: [...]` arrays and gradient `stops` reject `{$var: ...}` (`fills must be paints or colours`). Create gradients/multi-paints with placeholder stops, then immediately run `variable.bind {ids: [<id>], field: "fills/0/stops/<i>/color" | "fills/<i>/color" | "strokes/<i>/color" | "effects/<i>/color", variable: "<token>"}`.
   - **FigCraft `0.21.0` trap — `icons.insert`:** `icons.insert` accepts only hex `color` and inserts a wrapper `FRAME` containing child `VECTOR` layer(s). Immediately run `variable.bind {ids: [<vector_id>], field: "fill", variable: "<token>"}` (or `"stroke"`) on every child `VECTOR` — never only on the wrapper frame.
4. Build reusable base components (`component.create`, `component.createSet`) on `00 - Design System` (buttons, inputs, cards, navigation bars, chips/badges, list rows) and instantiate them on screens instead of drawing detached one-off shapes.
5. **`00 - Design System` Canvas-Chrome Spacing Spec:** FigCraft draws a `~20–24px` external label above every top-level frame and a purple `❖ Name` label above every `component` / `componentSet`:
   - Leave **`>= 48px` vertical gap** between top-level section frames (`DS/Header`, `DS/Typography`, `DS/ColorTokens`, `DS/Icons`, `DS/Components`).
   - Leave **`>= 44px` vertical clearance** between a section's header/subtitle and the top edge of any `component` or `componentSet` below it so purple `❖` labels never collide with headings.
   - Space icon component grids at **`>= 88px` horizontal × `>= 68px` vertical pitch** with concise names (`Sun`, `SunFill`, `Map`) so labels never truncate/collide into `❖ Ic... ❖ Ic...`.
   - Label every color swatch with **token name + hex code** (and Light/Dark rows when both modes exist).
6. Load an on-demand preset from `design-languages/*.md` **only** when the user requests a specific company design language (Google Material 3, Apple HIG, Samsung One UI, or Microsoft Fluent 2).

---

## 4. Token-Saving & Bounded-Polish Discipline

- **Batch Mutations:** Always group multi-layer creations and property edits into a single `batch` MCP tool call (or `command.batch` engine command) rather than issuing chatty single-layer tool calls.
- **Save Discipline:** Call `file.saveVersion` before major layout pivots and call `file.save` / `file.saveAs` before declaring any design task finished.
- **Scoped Reads Only:** Track top-level frame IDs and inspect targeted subtrees (`get_node` / scoped `inspect_document`). Avoid whole-document tree dumps (>10 KiB) when only a single screen or component is being edited.
- **Bounded Passes:** Fix layout, alignment, spacing, or contrast defects in **one batched pass** rather than open-ended micro-tweak loops. Stop once the defect list is resolved and let the user inspect live in the FigCraft window.
- **1-Shot Mandatory Visual Self-QA Gate (New Builds Only):**
  - On any **new `v1` build** or **major layout pivot**, run two quick programmatic theme checks **before** taking screenshots: (a) `design.assert {ids: [...], rules: ["token.hardcoded-color"], failOn: "low"}` (must be **0** findings — `failOn: "high"` misses `low`-severity unbound colors), and (b) `design.assert {ids: [...], rules: ["color.contrast"], modes: {"Color": "Light" | "Dark"}, failOn: "high"}` for **both** modes. Then invoke `screenshot` **once** per new screen (or one composite overview screenshot of the working page) **plus 1 composite screenshot of `00 - Design System`** *before* declaring completion — toggling `variable.setMode {ids: [...], collection: "Color", mode: "Dark"}` during QA to confirm Dark mode renders cleanly (no dark-on-dark text, stuck-light cards, or cream scrims) and restoring the intended default mode (`"Light"` unless Dark is requested) before saving. Inspect against the **8-Point Visual QA Checklist** (1. zero text clipping/padding overflow, 2. distinct per-item icons & no empty decorative list badges, 3. multi-path icon/micro-viz craft, 4. authentic material depth, bound `00 - Design System` components/variables, **0** `token.hardcoded-color` findings, & clean Light/Dark mode switch, 5. balanced viewport density with no dead voids, 6. true native OS feel & consistent cross-screen formatting, 7. `00 - Design System` canvas hygiene — zero colliding `❖`/frame labels, labeled swatches & synced style weights, 8. data-copy parity, sparkline-to-column X alignment, `>= 12px` text-to-badge clearance, horizontal pill/timeline fit `sum(children+gaps+pad) <= width`, explicit `layout: "grid"` `rowTracks` preserving row gaps, & equal sibling card footer baselines), then run **at most 1 bounded batched fix pass** if defects appear.
  - On **minor incremental revisions** (`v1 -> v2` spacing, color, copy, or small polish tweaks), keep **zero unsolicited screenshots** — only render if the user explicitly asks for *"render preview"* or *"visual check"*.

---

## 5. Anti-Slop Art Direction & Business-Type Matching

- **1-Line Design Read:** Before drawing a new screen, state a concise 1-line Design Read identifying the screen type, audience, surface intent mode, and aesthetic family.
- **Surface Intent Mode:** Classify every screen into one primary job before laying out content:
  - `Operate` — apps, dashboards, productivity tools, settings (scanability, hierarchy, and native ergonomics first).
  - `Persuade` — landing pages, pricing, onboarding conversion (focused narrative, clear primary CTA).
  - `Read` — documentation, articles, long-form content (comfortable line length, strong typographic rhythm).
  - `Experience` — portfolios, galleries, editorial showcases (visual pacing, generous negative space).
- **Business-Type Matching:**
  - Cafes, restaurants, retail shops, studios, hospitality, clinics, and everyday physical services MUST stay calm and grounded: clean imagery/photo zones, flat tactile color surfaces, warm or neutral backgrounds, and crisp typography.
  - Reserve dark glassmorphism, neon glows, heavy dark-mode backdrops, or shader-inspired accents strictly for software, developer tools, creative pro tools, or gaming apps—unless the user explicitly asks for them.
- **Platform-First Information Architecture Rule:** **Never copy one wireframe skeleton across multiple operating systems** ("1 wireframe, 3 skins"). When targeting or comparing company design languages (`design-languages/*.md`), the navigation model, layout topology, widget geometry, and micro-visualization style must follow each OS's native archetype (e.g., Apple Weather minimal bottom toolbar vs. multi-tab floating capsule; Material 3 Expressive asymmetric Bento + organic shapes; Fluent 2 desktop atmospheric hero + multi-column grid filling the viewport with zero dead voids).
- **Anti-Slop Bans (Hard Prohibitions):**
  - No nested card-in-card clutter — including hourly forecast strips or metric groups that wrap bordered/filled mini-cards inside another bordered/filled parent card.
  - No lazy 3-equal-card default rows when content hierarchy or importance actually differs.
  - No repetitive icon + heading + paragraph card grids where a tighter list, table, or asymmetric layout fits better.
  - No decorative kicker/eyebrow pill clutter above every heading, no gradient text on body/section headers, no one-sided colored accent bars pasted onto rounded cards, and no emoji used as UI icons.
  - **Lila Rule:** No default AI-purple glow or gratuitous violet gradients unless purple is an explicit brand color.
  - **Shape Consistency Lock:** Commit to one documented corner-radius scale per project; never mix arbitrary inconsistent radii across sibling controls.
  - Never skip heading levels (`H1` -> `H3` without `H2`) or add ungrounded decorative fluff.

---

## 6. UI Quality, Cross-OS Font Parity & Font-Conflict Precedence Rule

- **Realistic, Plain-Language Domain Copy Only:** Zero Lorem Ipsum, zero `"Card Title 1"`, zero placeholder `"John Doe"`, zero literal component/template names leaking into rendered UI copy (e.g., `"Now Bar"`, `"Tab Bar"`, `"FAB"`), and zero AI-slop buzzwords (*Elevate*, *Seamless*, *Unleash*, *Revolutionize*). Write concise, plain-language copy naming the action and object on controls (`2–4` words, e.g., *"Send invoice"*), keep location names/units/time spacing uniform across sibling screens (e.g., `68°F` vs `68°`, `"1 PM"` vs `"1PM"`), switch relative timestamps (`"340 days ago"`) to absolute dates after 1 week, and use accurate pluralization (`"1 member"`, not `"1 members"`).
- **Visual & Typographic Micro-Craft:** Use eased multi-stop gradients (intermediate stops along an ease curve) on atmospheric/overlay fades so gradients never show a hard edge; tighten tracking (`-0.02em`) on large display headings unless the active OS preset defines its own tracking; enable `tnum` on dynamic numeric columns/KPIs.
- **Semantic Layer Naming:** Every frame, group, and component must have a clear hierarchical name (`Header/NavBar`, `Card/DrinkItem`, `Button/PrimaryCTA`) — never leave default `Frame 42` or `Rectangle 7` names.
- **Component-First & Auto Layout:** Apply Auto Layout (`layout.add` or `layout: "grid"`) to all structural containers (headers, stacks, Bento grids, cards, lists, button internals, modals) with explicit padding, gap, and resizing rules so screens resize cleanly without overlapping or clipping text.
- **Zero 1-Primitive Fake Icons:** Never draw a Sun as a single circle, a Calendar as a solid rectangle, a Radar map as two flat ovals, or an active filled icon that loses its interior cutouts. First check `icons.libraries` and use `icons.insert` if Phosphor/Bootstrap libraries are installed; otherwise draw crisp multi-path SVG icons via `vector.generate {svg: "..."}` or `vector.create {path}` matching the platform's stroke/fill grammar.
- **Mandatory Distinct Navigation Icons:** Any reusable nav bar, tab bar, or sidebar item component containing an icon **must** expose a `component.addProperty {type: "instanceSwap"}` icon property backed by distinct icon components (or place distinct named SVG vector children per item). Shipping identical glyphs across sibling destinations is a hard defect.
- **Domain Micro-Visualizations Required:** Replace plain text-only metric boxes with native FigCraft visual widgets where appropriate — multi-stop `linearGradient` temperature/range bars, `ellipse` `arcStart`/`arcSweep`/`arcInner` gauges & compass rings, smooth `vector` sparklines/horizon curves, and layered map grid/contour paths.
- **Cross-OS Font Parity:** Allow installed system fonts by default, and define metric-compatible open-source fallbacks from FigCraft's bundled OFL font set (`Inter`, `Roboto`, `Noto Sans`, `Noto Sans Arabic`, `Liberation Mono`) whenever OS-locked fonts (`SF Pro`, `Segoe UI Variable`, `SamsungOne`) are missing on the host machine. Run `file.fontReport` when auditing font availability.
- **FONT-CONFLICT PRECEDENCE RULE (MANDATORY):** Explicit company design-language specifications (`design-languages/*.md`), user-requested fonts, and cross-OS metric-compatible fallbacks (`Inter`, `Roboto`, `Noto Sans`) **ALWAYS take strict precedence** over Taste Skill's legacy `Inter` font ban. All other Taste Skill rules—layout discipline, visual hierarchy, business-type matching, Shape Consistency Lock, and anti-slop bans—still apply in full even when `Inter`, `Roboto`, or `Noto Sans` is used.
