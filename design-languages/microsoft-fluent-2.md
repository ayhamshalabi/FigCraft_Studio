# Microsoft Fluent 2 (WinUI 3 & Fluent UI React v9) — Native Platform Anatomy

Load this preset **only** when the user explicitly requests Microsoft Fluent 2 / Windows 11 / WinUI 3 / Fluent UI React v9 styling.  
**Official Reference:** `fluent2.microsoft.design` & `learn.microsoft.com/windows/apps/design/` (WinUI 3, Mica/Acrylic, Title Bar, NavigationView, Typography).

---

## 1. Native Chrome & Hardware Framing

- **Windows 11 Desktop Window (`1280 x 800` or `1440 x 900`, `8px` rounded outer window frame):**
  - **Integrated Title Bar (`AppWindowTitleBar`, `32px` standard or `48px` tall with search/tabs):** Left-aligned app icon (`16px`) + app title (`Caption 12px` Regular) + optional Back button (`32px`) & `NavigationView` hamburger toggle (`40px`); optional centered `AutoSuggestBox` search (`32px` height); **strictly right-aligned Windows 11 caption controls** (`46 x 32px` each): Minimize (`─`), Maximize/Restore (`□`), Close (`✕`, turns `#C42B1C` red on hover).
  - **NavigationView Left Pane:** Collapsible `240–280px` expanded sidebar (or `48px` compact icon rail) seamlessly sharing the window's Mica backdrop; top hamburger toggle, grouped destinations, optional bottom `Settings` footer item.
  - **Content Layer:** Crisp elevated inner workspace (`LayerFillColorDefault`) inset with `8px` top-left corner radius against the Mica frame.
- **Fluent UI React v9 (Web):** 12-column responsive grid (`24px` margins, `16px` gutters), calm top Suite/App header + collapsible left rail without OS caption buttons when explicitly designing a browser web app.
- **Density Modes & Grid (`4px` micro / `8px` structural):**
  - `Standard` (Default): `32px` controls, `40px` nav items, `16–24px` page padding, `12–16px` card spacing.
  - `Compact` (Data-dense tools): `24–28px` controls, `32px` table rows, `8–12px` gaps.
  - `Touch`: `40–44px` controls for Windows tablets.

---

## 2. Signature Materials, Surfaces & Depth

- **Mica vs. Acrylic Layering:**
  - **Mica (`micaBase` / `colorNeutralBackground3`):** Long-lived primary window & `NavigationView` backdrop — calm, subtly wallpaper-tinted neutral surface (`#F3F3F3` light / `#202020` dark).
  - **Card Layer (`colorNeutralBackground1`):** Elevated primary content cards and settings expander rows (`#FFFFFF` light / `#2B2B2B`–`#2E2E2E` dark) resting cleanly over Mica.
  - **Acrylic (`acrylicSurface`):** Strictly reserved for **transient** surfaces (flyouts, context menus, popovers, command palettes) — `78–85%` translucent fill + backdrop blur + crisp `1px` border.
- **Signature `1px` Elevation Strokes:** Every card, input, secondary button, and flyout carries a precise low-opacity `1px` hairline border (`colorNeutralStroke2` for cards: `rgba(0,0,0,0.06)` light / `rgba(255,255,255,0.08)` dark; `colorNeutralStroke1` for controls) paired with restrained ambient + key shadows (`shadow2` cards, `shadow4` raised controls, `shadow16` flyouts, `shadow64` modals).
- **Brand & Semantics (`00 - Design System`, Light + Dark):**
  - **Light:** Mica `#F3F3F3`, Secondary `#F9F9F9`, Card `#FFFFFF`, Foreground1 `#242424`, Foreground2 `#616161`, Brand `#0F6CBD`.
  - **Dark:** Mica `#202020`, Secondary `#272727`, Card `#2B2B2B`, Foreground1 `#FFFFFF`, Foreground2 `#D6D6D6`, Brand `#479EF5`.
  - Semantics: `statusSuccess`, `statusWarning`, `statusDanger`.

---

## 3. Typography Weights, Scale & Cross-OS Fallbacks

- **Font Family:** `Segoe UI Variable` (`Display`, `Text`, `Small` optical sizes) on Windows; metric-compatible bundled OFL fallback **`Inter`** on macOS/Linux (`Cascadia Mono` -> **`Liberation Mono`**). **Font-Conflict Precedence:** `Segoe UI Variable` / `Inter` always override generic font bans.
- **Fluent 2 / Windows Type Ramp (Restrained Semibold Headings + Crisp Regular Body):**
  - `Display`: `68 / 92` Semibold | `Large Title`: `40 / 52` Semibold | `Title 1`: `28 / 36` Semibold | `Title 2`: `24 / 32` Semibold | `Subtitle`: `20 / 28` Semibold | `Body Large`: `18 / 24` Regular | `Body Strong`: `14 / 20` Semibold | `Body` (primary UI copy): `14 / 20` Regular | `Caption 1`: `12 / 16` Regular | `Caption 2`: `10 / 14` Regular.

---

## 4. Iconography, Shapes & Component Idioms

- **Fluent System Icons:** `16px` (inline/buttons/tree) and `20px` (nav/toolbar), crisp rounded-cap `1.5px` stroke (`Regular` at rest, `Filled` on active navigation or toggle state).
- **Restrained Corner Radii:** `2px` (checkboxes/badges) | `4px` (buttons, inputs, nav items, dropdowns) | `8px` (cards, flyouts, dialogs, outer Win11 window) | `9999px` (avatars, toggle tracks, status pills).
- **Native WinUI 3 Controls:**
  - **NavigationView Active Indicator:** Subtle tinted `4px`-radius row fill + signature **`3 x 16px` vertical brand-accent indicator bar** on the leading edge.
  - **Buttons (`32px` height, `4px` radius):** Accent Primary (`colorBrandBackground` + white text), Standard Secondary (`colorNeutralBackground1` + `1px` elevation stroke with slightly stronger bottom bevel), Subtle (transparent at rest).
  - **Inputs & Comboboxes (`32px`, `4px` radius):** `1px` `colorNeutralStroke1` border + stronger bottom edge (`2px` brand-accent bottom bar on focus).
  - **Settings Expander / Card Rows:** `8px` radius, `colorNeutralBackground1`, `1px` stroke, leading `20px` icon, title + muted subtitle, trailing toggle/dropdown/chevron.
  - **CommandBar:** `40px` horizontal toolbar with `16px` icon + `14px` label actions, vertical `1px` group dividers, and `...` overflow.
  - **Toggle Switch:** `40 x 20px` pill with `1px` outline when off, brand fill when on, paired with `"On"` / `"Off"` text label when appropriate.

---

## 5. Anti-Patterns / Never Mix Checklist

- **NEVER** omit the Windows 11 title bar and right-aligned Minimize/Maximize/Close caption buttons on a WinUI 3 desktop screen.
- **NEVER** use macOS traffic-light window controls (`red/yellow/green` circles on the left) or iOS/Android mobile bottom tab bars on a Windows 11 desktop app.
- **NEVER** use oversized `24–32px` mobile pill buttons or `26px` rounded consumer cards (Fluent 2 controls are `4px` radius, cards are `8px` radius).
- **NEVER** apply heavy Acrylic blur to permanent full-page content surfaces (use calm Mica for shell/backdrop and solid elevated cards with `1px` strokes for content).
- **NEVER** nest cards inside cards or omit the `1px` hairline border that defines Fluent 2 surface separation.
