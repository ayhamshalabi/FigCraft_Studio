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

> **On-Demand References:** Load [`references/visual-microcraft.md`](../../references/visual-microcraft.md) (§6 full **`break-ui`** 77-row adversarial fixture catalog, 19 failure signatures, check matrix, and 3-part report format), [`references/state-machines.md`](../../references/state-machines.md) (§1 component state matrix & reachable-only states, §2 cue-gated stress axes incl. `10×` quantity & `320px`/flex-squeeze containers, §4 precision deltas), [`references/copy-and-qa.md`](../../references/copy-and-qa.md) (§5: **5 empty-state types**, onboarding principles, i18n `30–40%` expansion, **Arabic/Persian/Kurdish ZWNJ + Yeh/Kaf + Hijri/Jalali digits**, Turkish `i/İ`, HTTP 400–500 error states), and [`references/illustration-styles.md`](../../references/illustration-styles.md) (when drawing an Empty-State SVG spot illustration — pick 1 consistent style pack from `assets/illustration-styles/`).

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
   - Show a calm, grounded empty state centered in the content region: simple minimal vector illustration (optionally styled with one consistent pack from [`references/illustration-styles.md`](../../references/illustration-styles.md) / `assets/illustration-styles/<id>.json` with child `VECTOR` fills/strokes bound to `"Color"` variables — seed hexes are role references only) or clean icon from `icons.libraries` / bundled `assets/icons/` (`scripts/get-icon.*`), clear 1-line explanation of why it is empty, and **one** clear primary CTA button to resolve it (e.g., *"Add your first expense"*). Zero Lorem Ipsum, zero emoji-as-icons.
3. **`<Screen> / State - Error`**
   - Distinguish recoverable fetch failure (inline error card/banner stating the specific cause + a retry button naming the affected item, e.g., *"Retry loading orders"*) or form validation error (inline field-level error message bound to semantic error tokens + summary banner).
   - Never rely on color alone: include clear error text and semantic icon/indicator with `>= 4.5:1` contrast (`inspect.contrast`).
4. **`<Screen> / State - Long-Text Overflow` (Adversarial Stress Test — `break-ui` + Cue-Gated `break`)**
   - Map every rendered field first (`Field | Source | Type | Limit or "no limit found" | Optional?`), apply the **cue-gated axis filter** from [`references/state-machines.md`](../../references/state-machines.md) §2 (keep only axes whose cue matches, name dropped axes in 1 line, add `10×` realistic count & `320px`/flex-squeeze container checks where applicable, and mark each observed break directly on the frame), then pull realistic worst-case fixtures from [`references/visual-microcraft.md`](../../references/visual-microcraft.md) §6 (77-row catalog across names/diacritics/ZWJ emoji/RTL, unbreakable emails/URLs/UUIDs/filenames, German/French `30–40%` expansion, numbers/money/currency/plurals, `0`/`1`/`1,000+` collections, timestamps, images, states — spread across **adjacent visible rows**, never nonsense `"aaaa..."` garbage). For multi-state single-component workbenches (Data / Account / Connection / Feature, reachable states only, never cross-product), see `references/state-machines.md` §1.
   - Pick per-field overflow rules deliberately (*wrap*, *end-truncate + disclosure*, *middle-truncate* for paths/emails/versions, *clamp*, *never truncate* numbers/dates), preserve Auto Layout wrapping, avatar non-squishing (`sizing: fixed`), `>= 12px` text-to-badge clearance, and Arabic/Persian/Turkish script safety (`references/copy-and-qa.md` §5). Run `text.fit {ids: [...], maxLines: 2, minSize: 12, orphans: true}` where fixed-width labels risk clipping. Report findings with the 3-part `break-ui` format (*What broke / Decisions for you / What held up*).

---

## Step 3 — Verify & Save

1. Run a scoped `design.audit` (`{ids: [<state_frame_ids>]}` in both `Light` and `Dark` modes) plus `design.assert {ids: [<state_frame_ids>], rules: ["token.hardcoded-color"], failOn: "low"}` (0 findings) and `color.contrast` checks for both modes.
2. **1-Shot Composite Visual Self-QA Pass:** Invoke **1 single composite `screenshot`** of the 4 generated state frames to visually verify Skeleton alignment, Empty-state balance, Error readability, and zero text clipping in Long-Text Overflow, running at most **1 bounded batched fix pass** if defects appear.
3. Save the `.figcraft` file (`file.save` / `file.saveAs`) and list the 4 generated frame IDs and any overflow fixes discovered. (Skip screenshots on minor follow-up tweaks.)
