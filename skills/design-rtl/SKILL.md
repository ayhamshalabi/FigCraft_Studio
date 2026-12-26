---
name: design-rtl
description: >-
  Optional, manual trigger only (/design-rtl). Dormant on LTR/English prompts.
  Creates a separate mirrored RTL copy of a target FigCraft screen with native
  RTL text direction, selective directional icon flipping, realistic Arabic/RTL
  copy, and CSS logical-property handoff notes. Invoke only when the user
  explicitly runs /design-rtl or explicitly requests RTL/Arabic/Hebrew mirroring.
---

# Design RTL (`/design-rtl`)

Produce a separate, culturally accurate Right-to-Left (RTL) mirrored copy of an existing FigCraft screen without mutating the LTR original.

---

## Step 1 — Non-Destructive Mirror Setup

1. Confirm the source LTR frame (name or ID) and target RTL language (default: Arabic, or Hebrew if requested). Inspect only the target frame (`get_node`).
2. Duplicate the source screen into a clearly labeled separate frame (`<Screen> / RTL (Arabic)`) using `frame.addBeside` or `edit.duplicate` (never overwrite the LTR screen).
3. Add a compact on-canvas header note above the mirrored artboard summarizing RTL verification checks and logical-property handoff notes.

---

## Step 2 — Structural & Typography Mirroring (Batched)

Execute mirroring in batched calls (`batch` / `command.batch`):

1. **Horizontal Flow Reversal:**
   - Reverse Auto Layout horizontal child ordering (leading navigation/back button moves to top-right; trailing actions move to top-left; leading list icons/avatars move to right edge; labels and inputs align right).
   - Mirror asymmetrical margins, indents, tab bar order, and step progress flows from right to left.
2. **Native RTL Text Direction & Font Parity:**
   - Apply FigCraft's native `text.direction` (`{direction: "rtl", ids: [...]}`) or `text.directionRtl` to all RTL text layers.
   - Use FigCraft's bundled OFL font **`Noto Sans Arabic`** (or **`Noto Sans Hebrew`** for Hebrew) unless the user specifies an installed Arabic/Hebrew typeface—strictly following the Font Rule (never default to `Inter`).
   - Increase line-height by **~15–20%** (`1.5–1.65x`) relative to Latin defaults so Arabic diacritics, ascenders, and descenders never clip vertically, and remove artificial positive letter-spacing (Arabic is cursive and must never be tracked apart).
3. **Realistic RTL Copy:**
   - Replace Latin UI text with natural, idiomatic Arabic (or Hebrew) domain copy—zero Lorem Ipsum, zero machine-garbled placeholders.
   - Keep numbers, phone numbers, currency formats, and embedded brand/URL tokens bidirectionally legible (`dir="ltr"` isolation noted for phone numbers/codes).

---

## Step 3 — Selective Icon Flipping Rules

Apply `object.flipH` **ONLY** to directional icons that convey reading order or navigation movement:

- **FLIP (`object.flipH`):** Back/forward arrows, chevrons, list-item disclosure carets, directional progress bars, send/reply arrows, sidebar collapse icons, alignment-left/right icons.
- **DO NOT FLIP:** Hardware status bars (`Chrome/iOS-StatusBar`, `Chrome/Android-StatusBar` — cutouts, clock, Wi-Fi, signal, and battery stay hardware-pinned in exact OS order), checkmarks, clocks/timers, play/pause media controls (universally left-to-right playback), search magnifying glass (standard convention), lock/shield/heart/star icons, brand logos, and photography/charts representing chronological time unless explicitly requested.

---

## Step 4 — Logical-Property Handoff Note & Save

Place a compact **RTL Engineering Handoff Note** beside or above the mirrored frame documenting logical CSS/platform properties for Phase 2 code generation:

- `margin-inline-start` / `margin-inline-end` (instead of `margin-left` / `margin-right`)
- `padding-inline-start` / `padding-inline-end`
- `inset-inline-start` / `inset-inline-end`
- `border-start-start-radius` / `border-end-end-radius`
- `text-align: start` / `dir="rtl"` on root container
- Explicit list of directional icon assets that require `scaleX(-1)` under `[dir="rtl"]`

Run `design.assert {ids: [<mirrored_id>], rules: ["token.hardcoded-color"], failOn: "low"}` (confirming 0 hardcoded colors after mirroring) and `color.contrast` in both `modes: {"Color": "Light"}` and `{"Color": "Dark"}`. Then run **1 single `screenshot` Visual Self-QA pass** on the mirrored RTL frame to confirm right-aligned flow, clean Arabic/Hebrew diacritic line-height (zero clipping), and selective directional icon flipping (applying at most 1 bounded fix pass if needed). Save the `.figcraft` file (`file.save` / `file.saveAs`) and report the mirrored frame ID and font report (`file.fontReport`). (Skip screenshots on minor follow-up tweaks.)
