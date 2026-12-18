# Microsoft Fluent 2 (WinUI 3 & Fluent UI React v9) — Design Language Preset

Load this preset **only** when the user explicitly requests Microsoft Fluent 2 / Windows 11 / WinUI 3 / Fluent UI React v9 styling.

---

## 1. Layout & Grid Rules

- **Base Grid:** `4px` micro-grid and `8px` structural rhythm.
- **Density Modes:**
  - `Standard` (Default desktop/web): `32px` standard inputs/buttons, `40px` nav items, `16–24px` page padding, `12–16px` card spacing.
  - `Compact` (Data-dense productivity/WinUI tools): `24–28px` controls, `32px` table rows, `8–12px` gaps.
  - `Touch / Comfortable`: `40–44px` controls for touch-capable Windows tablets.
- **Common Viewports:**
  - Desktop App (WinUI 3 / Web): `1280 x 800` or `1440 x 900` — collapsible `NavigationView` left pane (`240–280px` expanded, `48px` compact icon rail) + content surface.
  - Responsive Web (Fluent React v9): 12-column grid with `24px` margins and `16px` gutters.

---

## 2. Typography Scale & Cross-OS Fallback Fonts

- **Primary Font Family:** `Segoe UI Variable` (`Display`, `Text`, `Small` optical sizes) when installed on Windows; metric-compatible open-source fallback **`Inter`** (bundled OFL in FigCraft) on macOS/Linux. Monospace: `Cascadia Mono` -> **`Liberation Mono`**.
- **Font-Conflict Precedence:** `Segoe UI Variable` and its cross-OS fallback `Inter` take strict precedence over generic font bans.
- **Fluent 2 Type Ramp (Size / Line-Height / Weight):**
  - `Display`: `68 / 92` Semibold
  - `Large Title`: `40 / 52` Semibold
  - `Title 1`: `28 / 36` Semibold
  - `Title 2`: `24 / 32` Semibold
  - `Title 3`: `20 / 28` Semibold
  - `Subtitle 1`: `20 / 26` Semibold
  - `Subtitle 2`: `16 / 22` Semibold
  - `Body 1 Strong`: `14 / 20` Semibold
  - `Body 1`: `14 / 20` Regular (primary UI body copy)
  - `Body 2`: `16 / 22` Regular
  - `Caption 1`: `12 / 16` Regular (labels, secondary metadata)
  - `Caption 2`: `10 / 14` Regular

---

## 3. Color, Materials & Surface Token Structure

Organize `00 - Design System` color variables using Fluent 2 neutral + brand roles:

- **Layered Surfaces (Mica & Acrylic Representation):**
  - `colorNeutralBackground3` / `micaBase` (window chrome / navigation shell — calm subtly tinted neutral backdrop).
  - `colorNeutralBackground2` (grouped page sections / secondary canvas).
  - `colorNeutralBackground1` (primary elevated content cards, list surfaces, panels).
  - `acrylicSurface` (transient popovers, flyouts, context menus — translucent fill `78–85%` opacity + subtle backdrop blur + crisp 1px border).
- **Subtle 1px Strokes (Signature Fluent 2 Craft):**
  - `colorNeutralStroke2` (subtle card & container borders, `1px`).
  - `colorNeutralStroke1` (interactive control borders: inputs, secondary buttons, `1px`).
  - `colorNeutralStrokeAccessible` (high-contrast control outlines for checkboxes/radios).
- **Foregrounds & Brand:** `colorNeutralForeground1`, `colorNeutralForeground2`, `colorNeutralForeground3`; `colorBrandBackground` (e.g., `#0F6CBD` light / `#479EF5` dark), `colorBrandForeground1`; semantic `statusSuccess`, `statusWarning`, `statusDanger`.
- **Elevation Shadows:** Layered ambient + key shadows (`shadow2` cards, `shadow4` raised controls, `shadow8` tooltips, `shadow16` flyouts/menus, `shadow64` modal dialogs) always paired with a crisp `1px` border.

---

## 4. Corner Radii

- `None`: `0px` (full-bleed app edges, sharp dividers)
- `Small`: `2px` (checkboxes, subtle badges)
- `Medium`: `4px` (standard buttons, inputs, nav items, dropdowns, compact controls)
- `Large`: `6px` (secondary callouts)
- `XLarge`: `8px` (cards, flyouts, dialogs, main content panels, Windows 11 rounded corners)
- `Circular`: `9999px` (avatars, status badges, toggle thumbs, pill tags)

---

## 5. Component Patterns

- **NavigationView / Left Rail:** `48px` icon rail or `260px` expanded sidebar over Mica base; active item has a subtle pill/rounded background (`4px` radius) plus a `3 x 16px` vertical brand-accent indicator bar on the leading edge.
- **Buttons (`32px` standard height, `4px` radius):** Primary (`colorBrandBackground` + white text), Secondary (`colorNeutralBackground1` + `1px` stroke), Subtle (transparent rest state), Transparent.
- **Text Inputs & Comboboxes:** `32px` height, `4px` radius, `1px` `colorNeutralStroke1` border with a stronger `2px` bottom accent border (`colorBrandBackground`) on active/focus states.
- **Cards & Settings Expander Rows:** `8px` radius, `colorNeutralBackground1`, `1px` `colorNeutralStroke2` stroke, `shadow2`; avoid nested cards inside cards.
- **CommandBar / Toolbar:** Horizontal `40px` utility bar with `16px` icon + `14px` label actions, vertical divider hairlines between logical groups, and overflow `...` menu.

---

## 6. Light & Dark Mode Conventions

- Maintain `Light` and `Dark` modes in `00 - Design System` variables.
- **Light Mode:** Window/Mica backdrop `#F3F3F3`–`#F5F5F5`, primary card surface `#FFFFFF`, primary text `#242424`, secondary text `#616161`, subtle card stroke `rgba(0,0,0,0.06)`, brand accent `#0F6CBD`.
- **Dark Mode:** Window/Mica backdrop `#202020`, secondary layer `#272727`, primary card surface `#2B2B2B`–`#2E2E2E`, primary text `#FFFFFF`, secondary text `#D6D6D6`, subtle card stroke `rgba(255,255,255,0.08)`, brand accent `#479EF5`.
- Verify `>= 4.5:1` contrast for all body/caption text and `>= 3:1` for control outlines via `inspect.contrast`.
