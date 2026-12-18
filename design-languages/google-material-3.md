# Google Material 3 (Material You) — Design Language Preset

Load this preset **only** when the user explicitly requests Google Material 3 / Material You / Android M3 styling.

---

## 1. Layout & Grid Rules

- **Base Grid:** `4dp` / `8dp` baseline grid (`4px` micro-spacing, `8px` structural rhythm).
- **Window Size Classes:**
  - Compact (Mobile): `< 600px` — 4 columns, `16px` horizontal margins, `16px` gutter.
  - Medium (Tablet/Foldable): `600px–839px` — 8 columns, `24px` margins, `24px` gutter.
  - Expanded (Desktop/Large Tablet): `>= 840px` — 12 columns, `24px` margins, `24px` gutter.
- **Touch Targets:** Minimum `48 x 48px` hit target for every interactive control (even when visual icon is `24 x 24px`).

---

## 2. Typography Scale & Cross-OS Fallback Fonts

- **Primary Font Family:** `Roboto` (bundled OFL in FigCraft) or `Noto Sans` for broad multi-script coverage; optional expressive display pairing (e.g., `Figtree` or `Poppins` bundled OFL) only if brand identity calls for it.
- **Font-Conflict Precedence:** `Roboto` / `Noto Sans` take strict precedence over generic font bans.
- **Type Ramp (Size / Line-Height / Weight / Tracking):**
  - `Display Large`: `57 / 64` Regular (`-0.25px`)
  - `Display Medium`: `45 / 52` Regular (`0px`)
  - `Headline Large`: `32 / 40` Regular (`0px`)
  - `Headline Medium`: `28 / 36` Regular (`0px`)
  - `Title Large`: `22 / 28` Regular (`0px`)
  - `Title Medium`: `16 / 24` Medium (`+0.15px`)
  - `Body Large`: `16 / 24` Regular (`+0.5px`)
  - `Body Medium`: `14 / 20` Regular (`+0.25px`)
  - `Label Large`: `14 / 20` Medium (`+0.1px`) — buttons & tabs
  - `Label Medium`: `12 / 16` Medium (`+0.5px`) — navigation labels & chips
  - `Label Small`: `11 / 16` Medium (`+0.5px`) — badges & metadata

---

## 3. Color & Surface Token Structure

Organize `00 - Design System` color variables using M3 tonal roles:

- **Brand Accents:** `primary`, `onPrimary`, `primaryContainer`, `onPrimaryContainer`, `secondary`, `onSecondary`, `secondaryContainer`, `onSecondaryContainer`, `tertiary`, `onTertiary`, `tertiaryContainer`, `onTertiaryContainer`.
- **Tonal Surface Hierarchy (Replaces Heavy Drop Shadows):**
  - `surface` (base canvas)
  - `surfaceContainerLowest` -> `surfaceContainerLow` -> `surfaceContainer` -> `surfaceContainerHigh` -> `surfaceContainerHighest`
  - `onSurface` (primary text), `onSurfaceVariant` (secondary text/icons)
- **Outlines & Semantic:** `outline`, `outlineVariant` (subtle 1px dividers), `error`, `onError`, `errorContainer`, `onErrorContainer`.
- **Elevation:** Prefer tonal surface stepping (`surfaceContainerLow` / `High`) paired with subtle elevation shadows (`Level 1`–`Level 3`) rather than heavy dark drop shadows.

---

## 4. Corner Radii (Shape Scale)

- `None`: `0px` (full-bleed sheets/dividers)
- `Extra Small`: `4px` (text fields, tooltips, menus)
- `Small`: `8px` (chips, small cards)
- `Medium`: `12px` (standard cards, medium containers)
- `Large`: `16px` (FABs, large cards, navigation drawers)
- `Extra Large`: `28px` (dialogs, bottom sheets, expanded search bars)
- `Full (Pill)`: `9999px` (primary/secondary buttons, active nav indicators, segmented pills)

---

## 5. Component Patterns

- **Navigation Bar (Compact):** `80px` tall bottom bar, 3–5 destinations, active item uses a `64 x 32px` pill indicator (`secondaryContainer`) behind a filled `24px` icon.
- **Navigation Rail (Medium/Expanded):** `80px` wide vertical left rail with optional top FAB (`56 x 56px`, `16px` radius) and centered pill active indicators.
- **Top App Bar:** `64px` small/center-aligned or `112–152px` medium/large collapsing bar; shifts from `surface` to `surfaceContainer` on scroll.
- **Buttons:** `40px` height, `9999px` pill radius, `24px` horizontal padding (`16px` on leading-icon side). Hierarchy: Filled -> Filled Tonal -> Elevated -> Outlined -> Text.
- **Cards:** `12px` radius; choose ONE style per group (Elevated, Filled `surfaceContainerHighest`, or Outlined `1px outlineVariant`)—never stack cards inside cards.
- **Text Fields:** `56px` height, Filled (top-rounded `4px`, bottom indicator) or Outlined (`4px` radius, floating label).

---

## 6. Light & Dark Mode Conventions

- Maintain `Light` and `Dark` modes in the `Color` variable collection on `00 - Design System`.
- **Light Mode:** Base `surface` around neutral-98 (`#FEF7FF` / `#F8F9FA`), `primary` around tone 40, `primaryContainer` at tone 90.
- **Dark Mode:** Base `surface` around neutral-6 (`#141218` / `#121316`, never pure `#000000`), elevated containers step lighter (`surfaceContainerLow` -> `Highest`), `primary` desaturated to tone 80, `onPrimary` at tone 20.
- Verify `>= 4.5:1` contrast for `onSurface` and `onPrimaryContainer` in both modes using `inspect.contrast`.
