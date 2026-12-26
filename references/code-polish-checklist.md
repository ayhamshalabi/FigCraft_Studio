# Phase 2 Design-to-Code Polish Checklist (On-Demand Reference)

> **Strict Phase 2 Isolation:** Load this checklist **only** during `/figcraft-to-code` code generation. Never apply web/CSS/React runtime rules to Phase 1 FigCraft canvas builds.

Distilled from free, MIT-licensed engineering references: `emilkowalski/skills`, `ibelick/skills` (`baseline-ui`, `fixing-accessibility`, `fixing-motion-performance`), `vercel-labs/web-interface-guidelines`, and MIT-licensed UI skills from `vercel-labs/agent-skills` (`composition-patterns`, `react-view-transitions`).

---

## 1. Accessibility & Semantic Structure

- **Accessible Names:** Every interactive control needs an accessible name; icon-only buttons require `aria-label` (or `aria-labelledby`), every `<input>`/`<select>`/`<textarea>` needs a `<label>`, links need meaningful text (never `"click here"`), and decorative icons carry `aria-hidden="true"`.
- **Native Keyboard Controls:** Use `<button>`, `<a>`, `<dialog>`, and `<nav>` — never clickable `<div>`/`<span>` elements without full keyboard/role support. Never use `tabindex > 0`.
- **Dialogs, Focus & Escape:** Modals trap focus while open, restore focus to the trigger on close, and close cleanly on `Escape`. Render high-contrast `:focus-visible` rings (`>= 3:1`).
- **Forms & Errors:** Set `autocomplete` tokens where applicable, associate inline validation errors via `aria-describedby` / `aria-invalid`, and name the affected item on retry buttons (e.g., *"Retry loading orders"*).

---

## 2. Motion Performance, Interruptibility & View Transitions

- **Compositor-Only Properties:** Animate `transform` and `opacity` by default; never use `transition: all` and never animate layout properties (`width`, `height`, `top`, `left`) continuously on large surfaces.
- **Zero Layout Thrashing & Scroll-Event Jank:** Never interleave DOM layout reads and writes in the same frame, never drive animations from `scrollTop`/`scrollY` scroll listeners, and never leave unbounded `requestAnimationFrame` loops running without a stop condition.
- **Keep Blur/Filter Transitions Bounded:** Avoid animating heavy `backdrop-filter` / `filter` radii over large full-screen surfaces on mobile GPUs.
- **Interruptible Physics & UI Interruption Safety:** Draggable sheets, drawers, switches, and gestures must use interruptible spring physics animating from the element's *current* position/velocity (never restarting from zero or blocking clicks with `isAnimating` guards). Update state immediately on click, set `pointer-events: none` immediately on closing overlays, cancel stale timeouts on rapid toggles, and avoid `ease-in` or `scale(0)` on UI entrances (use `scale(0.9–0.97) + opacity: 0`, origin-aware from trigger).
- **Native View Transitions (React / Next.js):** When animating spatial continuity (shared elements, route/tab swaps, list reorder) without adding heavy animation libraries, prefer React `<ViewTransition>` / `document.startViewTransition` guarded with graceful fallback and `prefers-reduced-motion`.

---

## 3. Mobile-Native Web & Zero Layout Shift (CLS)

- **Viewport & Safe Areas:** Use `100dvh` (not `100vh`) for full-height mobile layouts, and apply `env(safe-area-inset-top/bottom/left/right)` padding so content never hides behind notches, Dynamic Island, or home indicators.
- **Touch Hygiene:**
  - Gate hover-only effects with `@media (hover: hover) and (pointer: fine)` to eliminate sticky hover states.
  - Set `touch-action: manipulation` and `-webkit-tap-highlight-color: transparent` on interactive controls, and `user-select: none` on pressable buttons.
  - Keep mobile web `<input>` font-size `>= 16px` so iOS Safari does not auto-zoom on focus.
  - Use `overscroll-behavior: contain` inside scrollable sheets, modals, and drawers so scroll never leaks to the page behind.
- **Zero Layout Shift & Image Safety:** Always declare explicit `width`/`height` or `aspect-ratio` on images/media, reserve skeleton dimensions matching final content, and add `flex-shrink: 0` on avatars/icons inside flex rows so they never squish into ovals.

---

## 4. Component Architecture, Typography, Theming & i18n

- **Clean Component APIs (From FigCraft `componentSet`):** Map multi-variant FigCraft components to explicit variant props or **compound components** (`<Card><Card.Header /><Card.Body /></Card>`) rather than proliferating conflicting boolean props (`isCompact`, `hasIcon`, `showFooter`, `isPrimary`).
- **Typography & Micro-Craft:**
  - Use `font-variant-numeric: tabular-nums` on dynamic counters, prices, timers, and data tables; cap long-form prose at `max-width: 65ch`; tighten tracking (`-0.02em`) on large display headings.
  - Use eased multi-stop CSS gradients on scrims/fades to eliminate visible hard gradient edges.
  - Use proper typographic punctuation (`…`, curly quotes) in user-facing UI copy.
- **Theming & URL State:** Declare `color-scheme: light dark` and matching `<meta name="theme-color">` for native browser chrome parity; reflect meaningful navigation/filter/tab state in the URL for deep-linking and Back-button support.
- **Locale-Safe Formatting:** Format numbers, currencies, dates, and plural counts with `Intl.NumberFormat`, `Intl.DateTimeFormat`, and `Intl.PluralRules` — and switch relative timestamps (`"340 days ago"`) to absolute dates once older than 7 days.
