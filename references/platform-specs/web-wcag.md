# Web Platform & WCAG 2.2 Accessibility Spec (FigCraft Edition)

> **On-Demand Reference:** Load when designing responsive web apps/sites or auditing web accessibility against **WCAG 2.2** (`Level A / AA`, plus noted `AAA` best practices). Adapted from `ehmo/platform-design-skills` (`skills/web/`, **MIT License**) with JS/HTML/CSS runtime snippets stripped — see [`references/code-polish-checklist.md`](../code-polish-checklist.md) for Phase 2 implementation syntax.

## 1. WCAG 2.2 Core Design Requirements
- **Color contrast (`SC 1.4.3`, `1.4.11`):**
  - Normal text (`<24px`, or `<18.66px` bold): **`>= 4.5:1`**.
  - Large text (`>=24px`, or `>=18.66px` bold): **`>= 3:1`**.
  - UI components, focus rings, form borders, and graphical status cues: **`>= 3:1`** against adjacent colors.
  - **Never** rely on color alone for errors, links, or statuses — pair with icon/text/underline.
- **Visible focus indicators (`SC 2.4.7`, `2.4.11` AA):** Design an explicit Focus state on every interactive control (`>= 2px` perimeter-equivalent ring, `3:1` contrast against adjacent colors, clear offset — never draw "outline: none" equivalents).
- **Target sizes (`SC 2.5.8` AA vs `2.5.5` AAA):**
  - **AA minimum:** `24×24px` (with clearance).
  - **Recommended / AAA touch floor:** **`44×44px`** with `>= 24px` spacing between adjacent borderless controls (`state-machines.md` §4).
- **Label in Name (`SC 2.5.3` A):** Whenever a control displays visible text, its accessible name (handoff annotation) must **include that visible text verbatim** so voice-control commands succeed.
- **Skip link & landmarks:** Annotate a `Skip to main content` link (first focus stop) and clear semantic landmark regions (`header`, `nav`, `main`, `aside`, `search`, `footer`) + single `<h1>` without skipped heading levels.
- **Forms & errors:** Persistent visible `<label>` (never placeholder-only!), explicit error text tied beside the failing field, live-region intent (`polite` status vs `assertive` alert), and non-color indicators.
- **Pinch-to-zoom & reflow (`SC 1.4.4`, `1.4.10`):** Designs must hold up at `200%` text zoom and narrow `320px` reflow without horizontal scrolling or clipped labels.

## 2. Responsive Breakpoints & Fluid Layout
- **Content-driven breakpoints** (break where layout stops fitting, not blindly by device name):
  - `~480px` (`30rem`) — single column begins feeling wide/cramped
  - `~768px` (`48rem`) — room for 2 columns
  - `~1024px` (`64rem`) — room for sidebar + main workspace
  - `1440px+` — capped measure (`45–65ch` prose, `~1152–1280px` content container) with balanced margins.
- **Touch vs pointer:** Every hover tooltip/dropdown must also open via click/tap and focus (`no hover-only interactions`). Pair visual hover states with matching focus-visible states.

## 3. Internationalization & RTL (Web)
- **Logical layout properties:** Frame Auto Layout & handoff notes in `start` / `end` (not hardcoded `left` / `right`), mirroring directional icons only (never clocks, logos, checkmarks, or media playback).
- **Zero text baked into images:** Keep translatable UI copy in real FigCraft text layers (`30–40%` expansion headroom; locale-aware numbers/dates/currencies/plurals — see `copy-and-qa.md` §5 & `state-machines.md` §4).

## 4. Web Handoff Notes (PWA & Semantic Specs)
- When designing installable web apps (PWA), document `theme_color` + `background_color` tokens matching Light/Dark polarity plus `192px` / `512px` icon assets in Phase 2 `/figcraft-to-code`.
- **Accessibility Pattern Annotations:** Mark `Tablist`, `Dialog` (focus trap + `Esc` + focus return), `Combobox`, `Tooltip`, `Breadcrumb`, and `Tree` roles cleanly for Phase 2 engineering.
- **Font Rule:** Follow `taste-craft.md` §6 & `impeccable-craft.md` §2 — **never default to `Inter`**.

## 5. Web WCAG Anti-Patterns
- Low-contrast placeholder-as-label inputs or light grey `3:1` body text.
- Hover-only dropdowns/tooltips or clickable cards with no visible focus indicator.
- Tiny `<24×24px` icon links packed together with zero spacing.
- Locking mobile zoom or baking headlines/buttons into raster images.
