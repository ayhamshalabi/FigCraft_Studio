# Samsung One UI — Design Language Preset

Load this preset **only** when the user explicitly requests Samsung One UI / Galaxy mobile or tablet styling.

---

## 1. Layout & Grid Rules (Viewing vs. Interaction Architecture)

- **Signature Two-Zone Ergonomics:**
  - **Viewing Area (Upper ~35–40% of viewport):** Generous, uncluttered header zone displaying the screen title, summary status, or hero context. Never crowd interactive buttons into the top corners when a bottom action fits.
  - **Interaction Area (Lower ~60–65% of viewport):** Reachable one-handed thumb zone holding primary lists, toggles, segmented cards, search bars, and action buttons.
- **Base Grid:** `8px` structural grid (`4px` micro-spacing).
- **Viewports & Margins:**
  - Galaxy Phone: `360 x 800` or `412 x 915` — `16–20px` outer horizontal margin for full-width rounded blocks, `24px` internal padding inside primary headers/dialogs.
  - Galaxy Tablet / Fold (Unfolded): `840 x 1180+` — dual-pane master/detail layout (`320–360px` left rail/list + fluid rounded right detail surface).
- **Touch Targets:** Minimum `48 x 48px` for all list controls, switches, and bottom bar icons.

---

## 2. Typography Scale & Cross-OS Fallback Fonts

- **Primary Font Family:** `SamsungOne` / `One UI Sans` if installed on the system; metric-compatible open-source fallback **`Roboto`** or **`Noto Sans`** (both bundled OFL in FigCraft) for reliable cross-OS parity.
- **Font-Conflict Precedence:** `SamsungOne` and its cross-OS fallbacks `Roboto` / `Noto Sans` take strict precedence over generic font bans.
- **Type Scale (Size / Line-Height / Weight):**
  - `Viewing Header Title`: `32–36 / 40–44` Regular or Light (centered or generously padded in upper viewing zone)
  - `Collapsed App Bar Title`: `20 / 26` Semibold
  - `Section Subheader`: `13 / 18` Semibold (muted secondary text, `16–20px` left inset above rounded card groups)
  - `List Item Primary`: `17 / 22` Regular/Medium
  - `List Item Secondary`: `13 / 18` Regular (muted)
  - `Body Copy`: `15 / 22` Regular
  - `Button / Tab Label`: `14–15 / 20` Semibold
  - `Caption / Badge`: `12 / 16` Medium

---

## 3. Color & Surface Token Structure

Organize `00 - Design System` color variables around soft, high-contrast grouped blocks:

- **Canvas & Card Surfaces:**
  - `bgCanvas` (outer screen backdrop)
  - `bgCard` (elevated rounded section containers — clean flat contrast against `bgCanvas`, minimal/no heavy drop shadows)
  - `bgElevated` (bottom sheets, floating dialogs, popups)
- **Typography & Dividers:** `textPrimary`, `textSecondary`, `textDisabled`, `dividerHairline` (subtle inset dividers inside grouped cards only).
- **Brand & Accent:** `accentPrimary` (Samsung Blue `#0381FE` / `#3E91FF` or product brand hue), `accentSoft` (tinted pill highlight), `semanticSuccess`, `semanticWarning`, `semanticError`.

---

## 4. Corner Radii (Generous Soft Rounding)

One UI is defined by unmistakably generous, friendly rounding across every container:

- `Grouped Section Card`: `26px` (signature One UI rounded block wrapping related rows)
- `Dialog / Bottom Sheet`: `26–28px` (anchored near bottom of screen for thumb reach)
- `Action Button / Primary CTA`: `9999px` (full pill, `44–48px` height)
- `Search Bar / Chip / Toggle Track`: `9999px` (full pill)
- `Compact Media / Thumbnail`: `14–18px`

---

## 5. Component Patterns

- **Expanding Viewing Header:** Top `220–280px` open header area with large screen title (`34px`) and optional 1-line subtitle, followed immediately by a compact action row (search, add, overflow menu) right at thumb transition height.
- **Rounded Grouped Blocks:** Group related settings, list items, or summary stats inside full-width `26px`-radius `bgCard` blocks separated by `12–16px` vertical gaps over `bgCanvas`.
- **Bottom-Anchored Controls:** Place primary CTAs, floating tabs, navigation bars (`56–64px` height), and confirmation dialogs (`Cancel` | `Confirm` side-by-side pills) at the bottom of the viewport.
- **Switches & Toggles:** Generous pill toggle switches (`46 x 26px`) with crisp active accent fill and clear focus separation from the row tap area.
- **Floating Bottom Pill Bar (Optional Modern One UI):** Compact floating pill navigation container (`9999px` radius) suspended `16px` above the bottom safe area for 3–4 top-level views.

---

## 6. Light & Dark Mode Conventions

- Maintain `Light` and `Dark` modes in `00 - Design System` variables.
- **Light Mode:** `bgCanvas = #F6F6F8` (soft off-white), `bgCard = #FFFFFF` (crisp white rounded blocks), `textPrimary = #010102`, `textSecondary = #636366`.
- **Dark Mode (AMOLED-Friendly):** `bgCanvas = #000000` (true black backdrop for OLED efficiency), `bgCard = #17171A` (soft dark charcoal `26px` rounded blocks), `bgElevated = #252529`, `textPrimary = #FAFAFA`, `textSecondary = #9C9CA3`.
- Verify `>= 4.5:1` text contrast inside both `#FFFFFF` and `#17171A` cards using `inspect.contrast`.
