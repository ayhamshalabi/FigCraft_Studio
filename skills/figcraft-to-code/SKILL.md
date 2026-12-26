---
name: figcraft-to-code
description: >-
  Phase 2 design-to-code handoff workflow designed for a fresh coding chat.
  Exports approved FigCraft design versions, W3C DTCG tokens.json, Code Connect
  mappings, and production assets into clean application code with tactile
  interaction polish. Use when the user runs /figcraft-to-code or asks to
  implement an approved FigCraft design in React, Tailwind, CSS, Jetpack
  Compose, SwiftUI, or Flutter. Do not use for drawing or editing designs in
  FigCraft.
---

# FigCraft to Code (`/figcraft-to-code`)

Translate a single **user-approved** version of a `.figcraft` design into production-ready application code—ideally executed inside a fresh Antigravity coding chat so Phase 1 design iterations consume zero context tokens.

---

## Step 1 — Pre-Code Handoff Gate (HARD STOP BEFORE WRITING CODE)

Before generating a single line of application code:

1. Inspect the `.figcraft` file's pages, top-level version frames (`figcraft-cli info --json <FILE>` or MCP `design_documents` / `inspect_document` — **never** reading `99 - Archive`), and saved version history (`version.list`).
2. List every available design version clearly (e.g., `v1`, `v2`, `v3` and any named `file.saveVersion` milestones) along with target framework detection from the current workspace (`package.json`, `build.gradle.kts`, `Package.swift`, `pubspec.yaml`, etc.).
3. **PAUSE AND WAIT** until the user explicitly confirms:
   - Which **exact version** (e.g., `v3`) is approved for code generation.
   - The target framework/stack if not already unambiguous.
   - Any `MOTION_INTENSITY` (1–10) dial carried over from `DESIGN_BRIEF.md` (default: `4` — crisp, restrained, purposeful).

Never guess which version is final.

---

## Step 2 — Export Design Tokens (W3C DTCG + Target Framework)

1. Export `00 - Design System` variables to a canonical **W3C DTCG `tokens.json`** file using FigCraft's native command:
   - `variable.export` with `{format: "dtcg", path: "tokens.json"}`.
2. Export or map tokens cleanly to the target project's native token layer:
   - **Plain CSS / Web:** `variable.export {format: "css", path: "src/styles/tokens.css"}` (generates `:root` default mode + `[data-<collection>="<mode>"]` dark/alternate modes).
   - **Tailwind CSS v4:** `variable.export {format: "tailwind", path: "src/styles/theme.css"}` (generates `@theme` variables `--color-*`, `--radius-*`, `--text-*`, `--spacing-*`, `--font-*`).
   - **React / Next.js / Vue / Svelte:** Consume the generated CSS custom properties or Tailwind `@theme` tokens directly—zero hardcoded magic hex values.
   - **Jetpack Compose (Android):** Map `tokens.json` into `Theme.kt` (`lightColorScheme`, `darkColorScheme`, `Typography`, `Shapes` + `MaterialTheme`).
   - **SwiftUI (iOS/macOS):** Map `tokens.json` into `DesignTokens.swift` (`Color` / Asset Catalog adaptive colors, `Font` styles, corner radius constants).
   - **Flutter:** `variable.export {format: "dart", path: "lib/theme/tokens.dart"}`.
   - **Uno Platform (.NET):** `variable.export {format: "uno", path: "Styles/Tokens.xaml.cs"}`.

---

## Step 3 — Code Connect & Production Asset Export

1. **Check for Code Connect mappings:**
   - Check for `figcraft.connect.json` in the repository or run `component_mappings` / `codeConnect.list` on the `.figcraft` file.
   - When mappings exist, reuse the mapped repository components (`importPath`, component `name`, and prop bindings) instead of re-implementing duplicate UI primitives.
   - To publish repository component mappings back to the `.figcraft` file when requested, run:
     `figcraft-cli connect publish --mappings figcraft.connect.json <FILE>` (use `--dry-run` first to preview).
2. **Export Production Assets (Icons, Raster Media, Platform Bundles):**
   - Use `export_assets` MCP tool or `figcraft-cli export`:
     - Web SVG/PNG icons: `figcraft-cli export --format svg --node <ID|NAME> --out <OUT> <FILE>`
     - Multi-scale mobile asset bundles: `figcraft-cli export --layout <flat|flutter|ios|android> --out <OUT_DIR> <FILE>`
     - Android Vector Drawables: `figcraft-cli export --format xml --vd-compat bestEffort --out <OUT_DIR> <FILE>`
     - *(Tip: if screens used the plugin's bundled offline icon packs from `assets/icons/`, Phase 2 code can install the matching free npm packages directly — `@phosphor-icons/*`, `@tabler/icons-*`, `lucide-*`, or `@hugeicons/react` + `@hugeicons/core-free-icons` — instead of inlining exported SVGs.)*
3. **Scoped Spec Extraction & Motion Export:** Read **only** the approved version's screen frames (`design_context` or targeted `get_node`) to extract exact Auto Layout flex/grid structure, typography styles, bound variables, and RTL logical properties if `/design-rtl` was created. If the `.figcraft` file contains a `"Motion"` variable collection or a **`03 - Motion Lab`** page, automatically export `motion.export {page: <motion_lab_id>, format: "json", path: "motion.json"}` (plus `{format: "css", path: "motion.css"}` for web stacks) alongside `tokens.json` so Phase 2 code preserves exact designer-tuned curves, delays, and reduced-motion timings.

---

## Step 4 — Phase 2 Design Engineering Polish (Emil + UI Skills + Vercel Web Guidelines)

Load [`references/code-polish-checklist.md`](../../references/code-polish-checklist.md) on demand during code generation for the complete accessibility, motion-performance, mobile-native web, CLS, component-composition, and i18n checklist. Apply these core standards strictly during code generation (calibrating motion amplitude to the brief's `MOTION_INTENSITY`, or keeping subtle restraint if unspecified):

### 1. Animation Decision Framework
- **Never animate high-frequency (`100+/day`) keyboard actions:** Command palettes, instant search filters, tab key focus jumps, and repetitive data-entry toggles should respond instantaneously (0ms) or with minimal opacity feedback—never sluggishly animated.
- **Reserve delight for rare or spatial-context moments:** Onboarding completion, first-time empty-to-populated state transitions, modal/sheet entries, and drag/gesture releases benefit from thoughtful motion.

### 2. Easing & Physics Discipline
- **Entrances & Exits:** Use crisp `ease-out` curves (`cubic-bezier(0.22, 1, 0.36, 1)` or platform equivalent) kept **under `300ms`** (`150–250ms` for menus/popovers/tooltips, `220–280ms` for sheets/dialogs). **Never** use `ease-in` on dropdowns or interactive entrances (it feels sluggish on start).
- **Interruptible & Gesture UI:** Use calibrated spring physics (e.g., SwiftUI `.spring(duration: 0.3, bounce: 0.1)`, Compose `spring(dampingRatio = 0.85f, stiffness = 400f)`, or CSS/Motion springs) for drawers, sheets, switches, and draggable controls so mid-flight retargeting feels natural.
- **No `transition: all`:** Explicitly transition compositor-friendly properties (`transform`, `opacity`, `background-color`, `border-color`) to avoid layout thrashing and unexpected width/height jank.

### 3. Tactile Interaction Details
- **Pressable Button Feedback:** Apply subtle tactile compression on press (`transform: scale(0.97)` on `:active` for buttons/chips; equivalent press scale on mobile) so controls feel physically responsive.
- **Grounded Scale Entry/Exit:** Popovers, dropdowns, and dialogs animate from `scale(0.95)` + `opacity: 0` to `scale(1)` + `opacity: 1`—**never** from `scale(0)`.
- **Trigger-Anchored `transform-origin`:** Popovers, context menus, and dropdowns MUST anchor their `transform-origin` to the opening trigger edge (e.g., `top right`, `bottom left`). Full-screen/backdrop modals stay centered (`center`).

### 4. Touch, Typography & Accessibility Craft
- **Pointer-Gated Hover:** Wrap hover-only transforms and hover elevations inside `@media (hover: hover) and (pointer: fine)` so touch devices never suffer sticky hover states after tap.
- **Tabular Numerals:** Apply `font-variant-numeric: tabular-nums` (or platform tabular figure API) on every dynamic number: counters, prices, timers, KPI metrics, and table columns so digits never jitter horizontally.
- **Readable Prose Measure:** Cap long-form reading columns at `max-width: 65ch` with comfortable line-height.
- **Keyboard Navigation & Visible Focus Rings:** Preserve semantic HTML/ARIA roles (`<button>`, `<nav>`, `<dialog>`, `aria-expanded`, `Escape` to close overlays) and render crisp `:focus-visible` focus rings (`2px` offset outline) with `>= 3:1` contrast.
- **Mandatory Reduced-Motion Fallbacks:** Always implement `@media (prefers-reduced-motion: reduce)` (and platform `UIAccessibility.isReduceMotionEnabled` / Android animator scale checks) replacing sliding/scaling spatial travel with gentle instant state swaps or subtle `opacity` crossfades—never leaving elements stuck invisible.

---

## Step 5 — Verification & Delivery Summary

1. Run the project's typecheck/lint/build command if present to confirm zero compile or token reference errors.
2. Report:
   - Approved FigCraft version implemented.
   - Token files generated (`tokens.json` + framework token output).
   - Code Connect components reused and assets exported.
   - Components/screens implemented and Phase 2 tactile/a11y checks verified.
