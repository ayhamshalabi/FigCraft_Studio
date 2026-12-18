# IBM Carbon Design System (v11) — Design Language Preset

Load this preset **only** when the user explicitly requests IBM Carbon / enterprise data-dense styling.

---

## 1. Layout & Grid Rules (2x Grid)

- **Base Grid:** Strict `8px` mini-unit (`0.5rem`) and `4px` sub-unit (`0.25rem`). Every spacing token, component height, and margin is a multiple of `4px`/`8px`.
- **Carbon 2x 16-Column Grid:**
  - `Small` (`320–671px`): 4 columns, `16px` gutter, `0px` or `16px` margin.
  - `Medium` (`672–1055px`): 8 columns, `32px` gutter, `16px` margin.
  - `Large` / `XLarge` (`1056–1583px`): 16 columns, `32px` gutter (`16px` condensed mode), `16px` margin.
  - `Max` (`>= 1584px`): 16 columns, `24px` margin.
- **Shell Geometry:** Persistent `48px` top `UI Shell` header (`#161616` in default dark shell) paired with a `256px` left `SideNav` (`48px` rail when collapsed).

---

## 2. Typography Scale & Cross-OS Fallback Fonts

- **Primary Font Family:** `IBM Plex Sans` when installed; metric-compatible open-source fallback **`Inter`** or **`Source Sans 3`** (both bundled OFL in FigCraft). Monospace: `IBM Plex Mono` -> **`Liberation Mono`**. Serif: `IBM Plex Serif` -> **`Source Serif 4`**.
- **Font-Conflict Precedence:** `IBM Plex Sans` and cross-OS fallbacks `Inter` / `Source Sans 3` take strict precedence over generic font bans.
- **Productive Type Set (Apps, Dashboards, Enterprise Tools):**
  - `heading-05`: `32 / 40` Regular (`0px`)
  - `heading-04`: `28 / 36` Regular (`0px`)
  - `heading-03`: `20 / 28` Regular (`0px`)
  - `heading-02`: `16 / 22` Semibold (`0px`)
  - `heading-01`: `14 / 18` Semibold (`+0.16px`)
  - `body-compact-01`: `14 / 18` Regular (`+0.16px`) — data tables & dense UI
  - `body-01`: `14 / 20` Regular (`+0.16px`) — standard app copy
  - `label-01`: `12 / 16` Regular (`+0.32px`) — form labels, table captions
  - `helper-text-01`: `12 / 16` Regular (`+0.32px`)
  - `code-01`: `12 / 16` Monospace (`+0.32px`)

---

## 3. Color & Layering Token Structure

Carbon v11 uses a strict **Layering Model** instead of shadows to separate surfaces (`background` -> `layer-01` -> `layer-02` -> `layer-03`):

- **Core Backgrounds & Layers:** `background`, `layer-01`, `layer-02`, `layer-03`, `field-01`, `field-02`.
- **Borders:** `border-subtle-00` / `01` / `02` (1px hairline structure), `border-strong-01` (input bottom borders, active dividers), `border-interactive` (`#0F62FE`).
- **Text Roles:** `text-primary`, `text-secondary`, `text-helper`, `text-placeholder`, `text-on-color`, `text-error`.
- **Interactive & Status:** `button-primary` (`#0F62FE`), `button-secondary` (`#393939`), `button-danger` (`#DA1E28`); `support-error` (`#DA1E28`), `support-success` (`#198038`), `support-warning` (`#F1C21B`), `support-info` (`#0043CE`).
- **Zero Decorative Shadows:** Rely on crisp `1px` borders and stepped `layer-01`/`02` surface tones; reserve shadows strictly for floating popovers, menus, and tooltips.

---

## 4. Corner Radii (Architectural Sharpness)

Carbon is intentionally sharp, geometric, and Swiss-editorial:

- `Buttons, Inputs, Cards/Tiles, Modals, Data Tables, Alerts`: **`0px`** (sharp 90-degree corners everywhere by default).
- `Tags / Pills / Toggle Tracks`: `9999px` (full pill solely for compact status tags and toggle switches).
- `Radio Buttons / Status Dots`: `9999px` (circular).
- **Shape Consistency Lock:** Never add arbitrary `8px` or `12px` card rounding when building a Carbon screen—preserve `0px` architectural precision.

---

## 5. Component Patterns

- **Buttons:** Sharp `0px` corners, heights: `sm (32px)`, `md (40px)`, `lg (48px)`, `xl (64px)`. Left-aligned text label (`16px` left padding) with optional right-aligned `16px` icon—signature Carbon button geometry.
- **Text Inputs:** `0px` radius, `field-01` background fill, `1px` bottom `border-strong-01` underline (no full 4-sided box outline at rest), `label-01` stacked `8px` above.
- **Data Tables:** First-class enterprise pattern — `48px` toolbar (search + filter + primary action), selectable rows (`32px` short / `40px` compact / `48px` md), sortable column headers, crisp `1px` horizontal row borders, monospace/tabular figures for numeric columns, pagination bar at bottom.
- **Tiles (Carbon's Card Equivalent):** Flat `layer-01` surface, `0px` radius, `16px` internal padding, separated cleanly on the 2x grid without decorative drop shadows.
- **Inline Notifications:** Sharp `0px` container with a `3px` left status bar (`support-info/success/warning/error`) and `1px` perimeter stroke (note: this is an explicit Carbon system specification for status banners, not decorative card flair).

---

## 6. Light & Dark Mode Conventions (4 Official Themes)

Maintain `White` (Light) and `Gray 100` (Dark) as the primary modes in `00 - Design System` (optionally adding `Gray 10` and `Gray 90`):

- **White (Light):** `background = #FFFFFF`, `layer-01 = #F4F4F4`, `layer-02 = #FFFFFF`, `text-primary = #161616`, `text-secondary = #525252`, `border-subtle-01 = #E0E0E0`, `interactive = #0F62FE`.
- **Gray 10 (Soft Light):** `background = #F4F4F4`, `layer-01 = #FFFFFF`, `layer-02 = #F4F4F4`.
- **Gray 100 (Dark):** `background = #161616`, `layer-01 = #262626`, `layer-02 = #393939`, `text-primary = #F4F4F4`, `text-secondary = #C6C6C6`, `border-subtle-01 = #393939`, `interactive = #4589FF`.
- Verify WCAG AA (`>= 4.5:1` text, `>= 3:1` UI borders/icons) across all layer steps using `inspect.contrast`.
