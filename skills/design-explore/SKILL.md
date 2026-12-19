---
name: design-explore
description: >-
  Manual trigger only (/design-explore). Generates 2 to 3 distinct A/B visual
  directions side-by-side in FigCraft before committing to a full multi-screen
  build, optionally contrasting company design languages and steering dials.
  Invoke only when the user explicitly runs /design-explore or asks to compare
  multiple visual directions; do not auto-trigger on standard single-screen UI
  design or code generation prompts.
---

# Design Explore (`/design-explore`)

Generate **2 to 3 genuinely distinct visual directions** side-by-side on a single FigCraft exploration page so the user can pick a winner before building a full multi-screen app.

---

## Step 0 — Mandatory Pre-Brief Web Research Gate (New Directions Only)

Before drafting directions or touching the canvas for any **new** visual exploration — **even when the user explicitly requests or compares company design languages** (Apple HIG, Material 3, Fluent 2, Samsung One UI) — run **2–3 targeted web searches**:

1. **Current Official Spec Check:** Verify the latest official guidelines and native component anatomy for each requested design language to avoid drift from local `design-languages/*.md` presets.
2. **Real-World Domain Inspiration:** Search for real-world visual inspiration for the exact app domain on the target platform(s) (e.g., native iOS Weather, Pixel Weather, Windows 11 native apps, Mobbin, official showcases) so every direction feels genuinely native and grounded in shipping design craft.

> **Token-Saving Scope Rule:** Skip web searches on minor incremental `v1 -> v2` exploration polish (spacing/color/copy tweaks) unless the user explicitly asks for fresh inspiration or switches design language.

---

## Step 1 — Parse Steering Inputs, 1-Line Design Read & Brief Check

Before creating any nodes, capture:

1. **Core Subject & Viewport:** Screen archetype (e.g., Home, Dashboard, Landing Hero, Checkout) and target device size.
2. **Surface Intent Mode (Impeccable):** Classify as `Operate`, `Persuade`, `Read`, or `Experience`.
3. **Business-Type Matching (Taste Skill):**
   - Physical venues, cafes, shops, hospitality, clinics, and everyday services stay grounded with clean photo zones, flat tactile surfaces, and crisp typography.
   - Dark glassmorphism, neon highlights, or moody backdrops are restricted to software, developer tools, creative pro tools, or gaming unless the user explicitly asks for them.
4. **Optional Steering Dials (1–10 scale, Taste Skill v2):**
   - `DESIGN_VARIANCE` (1 = familiar convention, 5 = balanced signature, 9–10 = bold editorial asymmetry).
   - `VISUAL_DENSITY` (1 = airy/generous whitespace, 5 = standard app rhythm, 9–10 = compact data-dense workspace).
   - `MOTION_INTENSITY` (1–10 — recorded in the brief metadata only and passed downstream to Phase 2 `/figcraft-to-code`; do not add code motion specs here).
5. **Optional Quick Steering Cues (Impeccable):** Accept single-word adjustments from the user such as `bolder`, `quieter`, `distill`, or `critique`.
6. **Optional Design Language Contrast:** If the user asks to compare company ecosystems (e.g., Apple HIG vs. Material 3 vs. Samsung One UI), read **only** the requested files from `design-languages/*.md` on demand.

Output a **1-line Design Read**, a 3-bullet summary of the 2–3 contrasting directions (Direction A, Direction B, optional Direction C), and a compact **"Inspiration & Platform Fidelity Notes"** block (3–5 concrete visual takeaways covering native chrome, surface materials, typography weights, and domain idioms + the 2–3 sources consulted — recorded in `DESIGN_BRIEF.md` when present) so the user can verify the direction before a single node is created.

---

## Step 2 — Enforce Font-Conflict Precedence & Anti-Slop Rules

- **Font-Conflict Precedence Rule:** Explicit company design-language specs (`design-languages/*.md`), user-requested fonts, and cross-OS metric-compatible fallbacks (`Inter`, `Roboto`, `Noto Sans` — bundled OFL in FigCraft) ALWAYS override Taste Skill's legacy `Inter` ban. All other Taste Skill anti-slop, hierarchy, Shape Consistency Lock, and business-type rules remain strictly enforced.
- **No Fake Variations & Platform-First Divergence:** Each direction must differ meaningfully in layout structure, typographic pairing/scale, surface contrast, and spatial rhythm—never just three identical screens with swapped accent colors. **When comparing multiple company design languages** (e.g., Apple HIG vs. Material 3 vs. Fluent 2), each direction MUST diverge in **navigation model, screen layout topology, widget geometry, and micro-visualization style** — never re-skin one shared wireframe.
- **Iconography & Micro-Viz Craft:** Check `icons.libraries` and use `icons.insert` if installed; otherwise draw crisp multi-path SVG icons via `vector.generate {svg}` / `vector.create {path}` (zero 1-primitive circles/squares, distinct glyph per nav item via `instanceSwap` or distinct children, and zero 2-oval map placeholders). Consult `references/os-chrome-and-viz.md` on demand for verified OS chrome, `arc` gauge, range-bar, sparkline, and `text.fit` recipes.
- **Anti-Slop Check:** Zero Lorem Ipsum, zero nested card-in-card clutter (including mini-cards inside hourly/metric containers), zero lazy 3-equal-card rows, zero decorative eyebrow pills, zero emoji-as-icons, zero Lila Rule default AI-purple glow.

---

## Step 3 — Build Side-by-Side Directions in FigCraft

1. Create or switch to a dedicated `01 - Exploration` page (`page.add` / `page.select`) so exploratory concepts stay separated from production versions.
2. Create minimal shared swatch/style notes or a compact palette strip above each direction (`Direction A`, `Direction B`, `Direction C`) spaced cleanly (`120px` horizontal gap) using batched MCP calls (`batch` / `command.batch`). If a `"Color"` variable collection exists (exact modes `["Light", "Dark"]`), **bind every fill, stroke, text color, gradient stop, and `icons.insert` child `VECTOR`** via `{$var: ...}` / `variable.bind` rather than mixing raw hex literals with bound backgrounds (see `references/os-chrome-and-viz.md` Section 0).
3. Apply Auto Layout (`layout.add`), semantic layer names (`DirA/Header/NavBar`, `DirB/Hero/Main`), realistic domain copy, and one consistent corner-radius scale per direction (Shape Consistency Lock).
4. Place a compact summary label above each artboard stating: Direction name, Design Language (if any), Font pairing, Surface Mode, and Dials (`Variance / Density / Motion`).
5. **1-Shot Composite Visual Self-QA Pass:** If a `"Color"` variable collection is defined, run `design.assert {ids: [<dir_ids>], rules: ["token.hardcoded-color"], failOn: "low"}` (0 findings) and verify `color.contrast` in both `modes: {"Color": "Light"}` and `{"Color": "Dark"}`. Then invoke **1 single composite `screenshot`** of the `01 - Exploration` page, inspect all side-by-side directions against the **8-Point Visual QA Checklist** (zero text clipping, distinct accurate nav icons, multi-path icon/micro-viz craft, authentic surface materials & clean bound-variable mode switching, balanced viewport density, true platform divergence, clean non-overlapping canvas labels, and data-copy parity / sparkline-column X alignment / aligned sibling card footer baselines with `>= 12px` text-to-badge clearance), and run **at most 1 bounded batched fix pass** if defects appear. (Skip screenshots on minor `v1 -> v2` exploration tweaks.)
6. Save the `.figcraft` file (`file.save` / `file.saveAs`).

---

## Step 4 — Decision Handoff

Ask the user to inspect the directions live in FigCraft and choose:
- **Pick a winner** (e.g., *"Proceed with Direction B"* -> transitions cleanly to `/design-ui` to formalize `00 - Design System` and build full screens), OR
- **Hybrid / Steer** (e.g., *"Direction A layout, quieter density, Material 3 controls"* -> duplicate into a non-destructive `v2` exploration row).
