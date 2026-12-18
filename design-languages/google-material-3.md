# Google Material 3 (Expressive / Material You) — Native Platform Anatomy

Load this preset **only** when the user explicitly requests Google Material 3 / Material You / Android M3 styling.  
**Official Reference:** `m3.material.io` (Material 3 Expressive, Tonal Surfaces, Shapes, Typography, Dynamic Color, Navigation).

---

## 1. Native Chrome & Hardware Framing

- **Android Phone (`412 x 915` or `360 x 800`, Compact `< 600dp`):**
  - **Top Status Bar (`32–40dp` edge-to-edge safe area):** Left-aligned clock (e.g., `12:30` or realistic non-`9:41` time in `Roboto` Medium `14px`), centered circular **punch-hole camera cutout** (`18–22px` circle), right-aligned Android Wi-Fi triangle + solid cellular wedge + vertical battery silhouette.
  - **Top App Bar:** `64dp` small/center-aligned or `112–152dp` medium/large collapsing bar; seamlessly shifts from `surface` to `surfaceContainer` on scroll.
  - **Navigation Bar:** Compact/flexible bottom bar (`64–80dp` + gesture area), 3–5 destinations; active destination uses a high-contrast `64 x 32dp` pill indicator (`secondaryContainer`) behind a **filled** `24dp` Material Symbol + `secondary`/`onSurface` label.
  - **Bottom System Gesture Bar (`24dp` safe area):** Thin centered horizontal pill (`108 x 4dp`, `9999px` radius) `8–10dp` from bottom edge.
- **Medium (`600–839dp`, Tablet/Foldable):** 8 columns (`24dp` margin/gutter) + `80dp` left **Navigation Rail** with optional `56 x 56dp` FAB (`16dp` radius).
- **Expanded (`>= 840dp`, Desktop/Large Tablet):** 12 columns (`24dp` margin/gutter) + permanent or modal Navigation Drawer.
- **Grid & Hit Targets:** `4dp`/`8dp` baseline grid, `16dp` mobile margins/gutters; minimum `48 x 48dp` interactive touch targets.

---

## 2. Signature Materials, Surfaces & Depth

- **Tonal Surface Hierarchy (No Heavy Drop Shadows):** M3 replaces drop shadows with stepped **Dynamic Color** tonal containers extracted from a cohesive seed palette (`Primary`, `Secondary`, `Tertiary`, `Neutral`, `Error` across 13 tones):
  - `surface` -> `surfaceContainerLowest` -> `surfaceContainerLow` -> `surfaceContainer` -> `surfaceContainerHigh` -> `surfaceContainerHighest`.
  - Pair with `onSurface` (primary ink), `onSurfaceVariant` (secondary ink/icons), `outline`, and `outlineVariant` (`1px` subtle dividers).
- **Color Accents & Vibrancy:** Use `primary` / `onPrimary`, `primaryContainer` / `onPrimaryContainer`, `secondaryContainer` / `onSecondaryContainer`, and `tertiaryContainer` / `onTertiaryContainer` so primary CTAs, active nav pills, and expressive badges pop while maintaining WCAG `>= 4.5:1` contrast.
- **Light & Dark Modes (`00 - Design System`):**
  - **Light:** `surface` neutral-98 (`#FEF7FF` / `#F8F9FA`), `primary` tone 40, `primaryContainer` tone 90.
  - **Dark:** `surface` neutral-6 (`#141218` / `#121316` — **never pure `#000000`**), elevated containers step lighter (`surfaceContainerLow` -> `Highest`), `primary` desaturated to tone 80, `onPrimary` tone 20.

---

## 3. Typography Weights, Scale & Cross-OS Fallbacks

- **Font Family:** `Roboto` / `Roboto Flex` or `Noto Sans` (bundled OFL in FigCraft); optional expressive display pairing (`Figtree` or `Poppins` bundled OFL) when brand personality calls for M3 Expressive headlines. **Font-Conflict Precedence:** `Roboto` / `Noto Sans` always override generic font bans.
- **M3 Expressive 30-Style System (15 Baseline + 15 Emphasized):**
  - Use **Emphasized** weights (`Medium`/`Semibold`/`Bold` on variable optical axes) for hero display moments, active states, and section anchors; keep body reading copy in crisp **Baseline** `Regular`:
  - `Display Large 57/64`, `Display Medium 45/52`, `Headline Large 32/40`, `Headline Medium 28/36`, `Title Large 22/28`, `Title Medium 16/24 Medium (+0.15px)`, `Body Large 16/24 Regular (+0.5px)`, `Body Medium 14/20 Regular (+0.25px)`, `Label Large 14/20 Medium` (buttons/tabs), `Label Medium 12/16 Medium` (nav/chips), `Label Small 11/16 Medium` (badges).

---

## 4. Iconography, Shapes & Component Idioms

- **Material Symbols:** `24dp` optical grid (`20dp` compact), uniform `1.5–2px` stroke; **outlined** in resting states, **filled** on active navigation/selection states.
- **M3 Expressive Shape Scale (Expanded Library + Generous Radii):**
  - `None 0dp` | `Extra Small 4dp` (text fields, menus) | `Small 8dp` (chips) | `Medium 12dp` (standard cards) | `Large 16dp` (FABs, large cards, drawers) | `Extra Large 28dp–32dp` (dialogs, sheets, hero weather/media containers, expanded search bars) | `Full 9999dp` (pill buttons, nav active indicators, segmented pills, expressive badges).
  - M3 Expressive encourages intentional geometric contrast (e.g., `28dp` rounded containers paired with crisp pill buttons, scalloped/soft-burst expressive badges, or pill-to-squircle active morphs).
- **Native Controls:**
  - **Buttons (`40dp` default, `9999dp` pill):** Filled -> Filled Tonal (`secondaryContainer`) -> Elevated -> Outlined -> Text.
  - **Filter & Assist Chips:** `32dp` height (`8dp` radius), `1px outline` at rest, `secondaryContainer` fill + leading checkmark when selected.
  - **Segmented Buttons:** `40dp` pill container split into 2–5 segments with `1px outline` dividers and `secondaryContainer` + checkmark on active segment.
  - **Cards:** Choose ONE style per group (Filled `surfaceContainerHigh`/`Highest`, Elevated, or Outlined `1px outlineVariant`); `12–24dp` radius depending on expressive scale.
  - **Text Fields (`56dp`):** Filled (top `4dp` radius + bottom active indicator) or Outlined (`4dp` radius + floating label).

---

## 5. Anti-Patterns / Never Mix Checklist

- **NEVER** put iOS `9:41`, Dynamic Island cutouts, iPhone horizontal battery/signal icons, iOS `34pt` inset grouped list chevrons, or translucent Apple Liquid Glass tab bars on an Android Material 3 screen.
- **NEVER** use pure `#000000` black as the base dark-mode `surface` (use neutral-6 `#141218` / `#121316` with stepped tonal containers).
- **NEVER** rely on heavy black drop shadows instead of M3 tonal surface stepping (`surfaceContainerLow` -> `Highest`).
- **NEVER** nest cards inside cards or mix Filled, Elevated, and Outlined cards arbitrarily inside the same list.
- **NEVER** use sharp `0px` buttons or desktop Windows/macOS window chrome on mobile Material 3 screens.
