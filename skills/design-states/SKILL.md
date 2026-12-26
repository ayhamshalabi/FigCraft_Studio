---
name: design-states
description: >-
  Manual trigger only (/design-states). Generates Loading (Skeleton), Empty,
  Error, and Long-Text Overflow UI state frames beside an existing FigCraft
  screen. Invoke only when the user explicitly runs /design-states or asks for
  edge-case UI states; do not auto-trigger on initial screen creation.
---

# Design States (`/design-states`)

Generate the four essential production resilience states beside any target screen in FigCraft so engineering handoff never misses real-world edge cases.

---

## Step 1 — Identify Target Screen & Preserve Source

1. Confirm which screen frame (by name or ID, e.g., `v2 / Home`) to expand. Inspect only that target frame (`get_node`).
2. Leave the original happy-path screen completely untouched. Create the 4 state frames beside it (`frame.addBeside` or `edit.duplicate` with clean `80px` horizontal gaps) on the active page or a dedicated `02 - Edge States` page if the user prefers.
3. Add a compact header label above the row (`States for <ScreenName>`).

---

## Step 2 — Generate All 4 Resilience Frames (Batched)

Use `batch` / `command.batch` to construct all four frames while preserving the project's `00 - Design System` variables (binding **every** fill, stroke, text color, gradient stop, and `icons.insert` child `VECTOR` via `{$var: ...}` / `variable.bind` — zero raw hex), Auto Layout rules, and Shape Consistency Lock:

1. **`<Screen> / State - Loading (Skeleton)`**
   - Keep real persistent navigation chrome (top bar, bottom nav/sidebar) intact so layout does not jump.
   - Replace dynamic content blocks with neutral tonal skeleton placeholders matching exact line heights, avatar circles, and card proportions (no spinning full-screen blocker unless the screen has zero chrome).
2. **`<Screen> / State - Empty`**
   - Keep navigation shell intact.
   - Show a calm, grounded empty state centered in the content region: simple minimal vector illustration or clean icon from `icons.libraries` / bundled `assets/icons/` (`scripts/get-icon.*`), clear 1-line explanation of why it is empty, and **one** clear primary CTA button to resolve it (e.g., *"Add your first expense"*). Zero Lorem Ipsum, zero emoji-as-icons.
3. **`<Screen> / State - Error`**
   - Distinguish recoverable fetch failure (inline error card/banner stating the specific cause + a retry button naming the affected item, e.g., *"Retry loading orders"*) or form validation error (inline field-level error message bound to semantic error tokens + summary banner).
   - Never rely on color alone: include clear error text and semantic icon/indicator with `>= 4.5:1` contrast (`inspect.contrast`).
4. **`<Screen> / State - Long-Text Overflow` (Adversarial Stress Test)**
   - Stress-test the screen with realistic worst-case production fixtures — not sanitized demo text:
     - Extra-long compound/diacritic names (e.g., `Aleksandra Wiśniewska-Kowalczyk`) and **1-letter names** (`Jo`) to verify min-width balance.
     - Unbreakable long email/identifier (`bartholomew.fitzgerald@northwind-holdings.example.com`) and 2-line localized titles.
     - Extreme numeric values (`99,999+` badge count, `1,284 members`, 7-digit currency with `tnum`) plus missing optional fields.
   - Verify Auto Layout wrapping, truncation/ellipsis rules, avatar non-squishing (`sizing: fixed`), and `>= 12px` text-to-badge clearance — running `text.fit {ids: [...], maxLines: 2, minSize: 12, orphans: true}` where fixed-width labels risk clipping — so zero text overflows containers or collides with adjacent buttons/badges.

---

## Step 3 — Verify & Save

1. Run a scoped `design.audit` (`{ids: [<state_frame_ids>]}` in both `Light` and `Dark` modes) plus `design.assert {ids: [<state_frame_ids>], rules: ["token.hardcoded-color"], failOn: "low"}` (0 findings) and `color.contrast` checks for both modes.
2. **1-Shot Composite Visual Self-QA Pass:** Invoke **1 single composite `screenshot`** of the 4 generated state frames to visually verify Skeleton alignment, Empty-state balance, Error readability, and zero text clipping in Long-Text Overflow, running at most **1 bounded batched fix pass** if defects appear.
3. Save the `.figcraft` file (`file.save` / `file.saveAs`) and list the 4 generated frame IDs and any overflow fixes discovered. (Skip screenshots on minor follow-up tweaks.)
