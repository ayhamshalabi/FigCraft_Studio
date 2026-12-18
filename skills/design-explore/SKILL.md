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

## Step 1 — Parse Steering Inputs & 1-Line Design Read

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

Output a **1-line Design Read** plus a 3-bullet summary of the 2–3 contrasting directions (Direction A, Direction B, optional Direction C).

---

## Step 2 — Enforce Font-Conflict Precedence & Anti-Slop Rules

- **Font-Conflict Precedence Rule:** Explicit company design-language specs (`design-languages/*.md`), user-requested fonts, and cross-OS metric-compatible fallbacks (`Inter`, `Roboto`, `Noto Sans` — bundled OFL in FigCraft) ALWAYS override Taste Skill's legacy `Inter` ban. All other Taste Skill anti-slop, hierarchy, Shape Consistency Lock, and business-type rules remain strictly enforced.
- **No Fake Variations:** Each direction must differ meaningfully in layout structure, typographic pairing/scale, surface contrast, and spatial rhythm—never just three identical screens with swapped accent colors.
- **Anti-Slop Check:** Zero Lorem Ipsum, zero nested card-in-card clutter, zero lazy 3-equal-card rows, zero decorative eyebrow pills, zero emoji-as-icons, zero Lila Rule default AI-purple glow.

---

## Step 3 — Build Side-by-Side Directions in FigCraft

1. Create or switch to a dedicated `01 - Exploration` page (`page.add` / `page.select`) so exploratory concepts stay separated from production versions.
2. Create minimal shared swatch/style notes or a compact palette strip above each direction (`Direction A`, `Direction B`, `Direction C`) spaced cleanly (`120px` horizontal gap) using batched MCP calls (`batch` / `command.batch`).
3. Apply Auto Layout (`layout.add`), semantic layer names (`DirA/Header/NavBar`, `DirB/Hero/Main`), realistic domain copy, and one consistent corner-radius scale per direction (Shape Consistency Lock).
4. Place a compact summary label above each artboard stating: Direction name, Design Language (if any), Font pairing, Surface Mode, and Dials (`Variance / Density / Motion`).
5. Save the `.figcraft` file (`file.save` / `file.saveAs`). Do **not** run PNG `render` / `screenshot` calls unless the user explicitly asks for a visual check.

---

## Step 4 — Decision Handoff

Ask the user to inspect the directions live in FigCraft and choose:
- **Pick a winner** (e.g., *"Proceed with Direction B"* -> transitions cleanly to `/design-ui` to formalize `00 - Design System` and build full screens), OR
- **Hybrid / Steer** (e.g., *"Direction A layout, quieter density, Material 3 controls"* -> duplicate into a non-destructive `v2` exploration row).
