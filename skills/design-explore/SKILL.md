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

> **Pre-Flight Check:** Follow `skills/design-ui/SKILL.md` (§0 Pre-Flight MCP Connection Guard) before invoking any FigCraft MCP tool.

---

## Step 0 — Mandatory Pre-Brief Research & On-Demand Playbooks (New Directions Only)

Before drafting directions or touching the canvas for any **new** visual exploration — **even when the user explicitly requests or compares company design languages** (Apple HIG, Material 3, Fluent 2, Samsung One UI):

1. **Load on-demand craft references** (skip on minor `v1 -> v2` exploration tweaks):
   - [`references/taste-craft.md`](../../references/taste-craft.md) — 5 visual-direction archetype playbooks, dial presets, layout rhythm, hero/card/panel rules, OKLCH calibration, typography, media, and drawn-object/mascot rules.
   - [`references/impeccable-craft.md`](../../references/impeccable-craft.md) — 5-step visual-world derivation, 4 AI-default cluster warnings, mode rules, and 6 post-build steering playbooks (`bolder`, `quieter`, `distill`, `delight`, `clarify`, `polish`).
   - [`references/copy-and-qa.md`](../../references/copy-and-qa.md) (§1–§3) — Voice Card, 12 copy registers, 14 hero forms, and copy-tell guardrails.
   - [`references/visual-microcraft.md`](../../references/visual-microcraft.md) (§1–§4) — static micro-craft and evidence-backed research discipline.
   - **Optional Offline Domain Lookup (`assets/design-data/`):** Run `scripts/get-style.ps1 brief -Query "<domain>"` (Windows) or `scripts/get-style.sh brief --query "<domain>"` (macOS/Linux) to pull 3 distinct non-deprecated styles, 3 domain palettes, 3 `Inter`-demoted font pairings, and industry UX reasoning/anti-patterns offline (zero Python/network). Treat results as **diverse starting seeds**, never rigid templates, and honor any `fontWarning` flag under the Strict Font Rule.
   - *(Illustrated concepts only)* [`references/illustration-styles.md`](../../references/illustration-styles.md) — 14 SVG spot-illustration style specs (`assets/illustration-styles/`) + `isometric-v2`, so directions can contrast visual picture language cleanly (never force seed palettes unrequested).
2. **Run 2–3 targeted web searches:**
   - **Current Official Spec Check:** Verify the latest official guidelines and native component anatomy for each requested design language to avoid drift from local `design-languages/*.md` presets.
   - **Real-World Domain Inspiration:** Search across diverse sources (direct peers + cross-domain artifacts/print/native apps + official showcases) following `references/visual-microcraft.md` §4 (*memory tells you where to look, never what you saw*).

> **Token-Saving Scope Rule:** Skip web searches and full playbook reloads on minor incremental `v1 -> v2` exploration polish (spacing/color/copy tweaks) unless the user explicitly asks for fresh inspiration or switches design language.

---

## Step 1 — Visual-World Derivation, Per-Direction Dials & Brief Check

Before creating any nodes, capture:

1. **Core Subject & Viewport:** Screen archetype (e.g., Home, Dashboard, Landing Hero, Checkout) and target device aspect (`402×874` / `412×915` mobile, `1440×900` desktop — portrait for phone, landscape for desktop).
2. **Surface Intent Mode:** Classify per surface as `Operate`, `Persuade`, `Read`, or `Experience` (`references/impeccable-craft.md` §5 — e.g., `Operate` caps world influence to 4 contributions; `Read` keeps the reading column calm).
3. **5-Step World Derivation (New Custom Directions):** Anchor the product's mechanism + name the predictable category page AND its predictable opposite (the rut); list 7 concrete cultural references spanning `≥3` material families; weigh challengers on *audience identification* and *product clarity* (never borrowing "clothes"); draft a compact internal 6-block Direction Contract (`THESIS / OWN-WORLD / STORY / FIRST VIEWPORT / FORM / FINISH`).
4. **Independent Per-Direction Steering Dials (1–10 scale):** Assign **separate** dials to **each** direction (`DirA`, `DirB`, `DirC`) — never reuse one dial tuple across all 3:
   - `DESIGN_VARIANCE` (1–3 predictable grid, 4–7 offset, 8–10 asymmetric).
   - `VISUAL_DENSITY` (1–3 airy gallery, 4–7 balanced, 8–10 cockpit/mono numerals).
   - `MOTION_INTENSITY` (1–10 — design-time intent only; recorded for `/design-prototype` and Phase 2 `/figcraft-to-code`).
5. **Optional Quick Steering Cues (`references/impeccable-craft.md` §7):** Honor `bolder`, `quieter`, `distill`, `delight`, `clarify`, `polish`, or exploration registers `plain` / `safer` / `bolder`.
6. **Optional Design Language Contrast:** If comparing company ecosystems (Apple HIG vs. Material 3 vs. Fluent 2 vs. One UI), read **only** the requested `design-languages/*.md` files on demand.

Output a **1-line Design Read**, 3 distinct direction summaries (each with a plain 2–3 word `label`, 1 jargon-free `thesis`, Archetype/OS, **own** dials, **own** font pairing, **own** color strategy/polarity, and **own** Copy Register & Hero Form), and a compact **"Inspiration & Platform Fidelity Notes"** block (3–5 concrete visual takeaways + sources consulted — recorded in `DESIGN_BRIEF.md` when present) before creating a single node.

---

## Step 2 — Enforce Font Rule, World Commitment & Anti-Slop Craft

- **Strict Font Rule:** **Never default to `Inter`** (`Inter Tight`, `Inter Display` included). Use `Inter` **only** when explicitly requested or strictly as a missing-OS-font fallback (`SF Pro`, `Segoe UI Variable`, `SamsungOne`). Avoid overused training-data defaults listed in `references/taste-craft.md` §6 and `references/impeccable-craft.md` §2 unless justified by the brief or pinned identity. Each custom direction should use its own purposeful font pairing (family cap `1–2` per direction).
- **Shared Technical Craft:** Consult `references/os-chrome-and-viz.md` on demand for FigCraft `0.21.0` binding traps (§0), icon source order including the **4 bundled offline packs** in `assets/icons/` via `scripts/get-icon.*` (§1), canonical OS status bars (§2), and micro-viz / `text.fit` recipes (§3).
- **True Divergence (No Fake Variations):** Directions **2 & 3** must alter structural uncertainty — navigation model, screen layout topology, focal framing, widget geometry, density, polarity, typography, and micro-visualization style — **never** a "tidier/simpler" copy or color-swap of Direction 1. When comparing company design languages, each direction follows its OS's native archetype (`references/impeccable-craft.md` §8).

---

## Step 3 — Build Side-by-Side Directions in FigCraft

1. Create or switch to a dedicated `01 - Exploration` page (`page.add` / `page.select`) so exploratory concepts stay separated from production versions.
2. **Independent Palettes Per Direction (Do Not Force One Shared `"Color"` Collection):** Place a compact palette strip above each direction (`DirA`, `DirB`, `DirC`, spaced with `120px` horizontal gaps) using batched MCP calls (`batch` / `command.batch`). Give each direction **its own** colors — either separate variable collections (`Color/DirA`, `Color/DirB`, `Color/DirC`, each with explicit `["Light", "Dark"]` modes when testing dark/light parity) **or** direct exploration hex fills/strokes/text so concepts never collapse onto one shared neutral palette. Promote **only the winning direction** into the canonical `"Color"` collection on `00 - Design System` when transitioning to `/design-ui`.
3. Apply Auto Layout (`layout.add`), semantic layer names (`DirA/Header/NavBar`, `DirB/Hero/Main`), realistic brief-grounded copy in each direction's Copy Register (`references/copy-and-qa.md` §1–§3), and one consistent corner-radius scale **per direction** (Shape Consistency Lock). On mobile OS-native directions, instantiate the exact canonical `Chrome/iOS-StatusBar` (§2A) or stock `Chrome/Android-StatusBar` (§2B) geometry from `references/os-chrome-and-viz.md` — never improvise per-direction cutouts or battery/signal icons.
4. Place a compact summary label above each artboard stating: Direction name + `thesis`, Archetype / Design Language, Font pairing, Surface Mode, Polarity, Copy Register, and **that direction's** Dials (`V / D / M`).
5. **1-Shot Composite Visual Self-QA Pass (Contrast-Only Gate During Exploration):** Run `design.assert {ids: [<dir_ids>], rules: ["color.contrast"], failOn: "high"}` on each direction (**skip** `token.hardcoded-color` during exploration so divergent palettes stay unobstructed; it runs in production `/design-ui` & `/design-audit`). If a direction uses its own `Color/DirX` dual-mode collection, verify `color.contrast` in both `Light` and `Dark`. Then invoke **1 single composite `screenshot`** of `01 - Exploration`, inspect all directions against the **8-Point Visual QA Checklist** (zero clipping, distinct accurate nav icons, multi-path icon/micro-viz craft, authentic materials, balanced viewport density, true structural & aesthetic divergence, clean non-overlapping labels, and alignment/clearance), plus `references/taste-craft.md` §10 mechanical checks. Run **at most 1 bounded batched fix pass** if defects appear. (Skip screenshots on minor `v1 -> v2` exploration tweaks.)
6. Save the `.figcraft` file (`file.save` / `file.saveAs`).

---

## Step 4 — Decision Handoff

Ask the user to inspect the directions live in FigCraft and choose:
- **Pick a winner** (e.g., *"Proceed with Direction B"* -> transitions cleanly to `/design-ui`, which promotes Direction B's palette, type pairing, and components into canonical `00 - Design System` `"Color"` variables and runs strict `token.hardcoded-color = 0`), OR
- **Hybrid / Steer** (e.g., *"Direction A layout, `quieter` density, Material 3 controls"* -> duplicate into a non-destructive `v2` exploration row applying the matching playbook from `references/impeccable-craft.md` §7).
