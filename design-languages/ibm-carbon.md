# IBM Carbon Design System (v11) — Native Platform Anatomy

Load this preset **only** when the user explicitly requests IBM Carbon / enterprise data-dense styling.  
**Official Reference:** `carbondesignsystem.com` (Carbon v11 Themes, Layer Tokens, UI Shell, 2x Grid, IBM Plex Typography, Pictograms/Icons).

---

## 1. Native Chrome & Hardware Framing

- **Enterprise Web / Desktop Workspace (`1280 x 800`, `1440 x 900`, or `1584+` Max):**
  - **Persistent `UI Shell` Global Header (`48px` height, sharp `0px`):** Typically inline-themed dark (`g100` `#161616` with `#393939` `1px` bottom border) even over a `White` or `Gray 10` workspace; leading menu toggle (`48 x 48px`) + product name (`IBM` Regular + `Product` Semibold `14px`), optional horizontal top nav links (`14px`), and right-aligned `48 x 48px` global utility icon slots (Search, Notifications, App Switcher, User).
  - **Left `SideNav` (`256px` expanded / `48px` icon rail collapsed):** Anchored directly below the `48px` header with `1px` `border-subtle` edge; active item carries a crisp `3px` left `#0F62FE` (`interactive`) bar + subtle `layer` highlight.
  - **Optional Right Slide-Over Panel:** Anchored to the right edge below the `48px` header for contextual inspector/notifications.
  - *(Carbon is a web/enterprise workspace system — do NOT frame Carbon web dashboards in mobile iOS/Android phone chrome or macOS traffic lights unless explicitly asked for a desktop wrapper.)*
- **Carbon 2x 16-Column Grid (`8px` mini-unit / `4px` sub-unit):**
  - `Small` (`320–671px`): 4 cols, `16px` gutter | `Medium` (`672–1055px`): 8 cols, `32px` gutter, `16px` margin | `Large/XLarge` (`1056–1583px`): 16 cols, `32px` gutter (`16px` condensed), `16px` margin | `Max` (`>= 1584px`): 16 cols, `24px` margin.

---

## 2. Signature Materials, Surfaces & Depth

- **Strict Layering Model (Zero Decorative Shadows):** Carbon v11 separates nested surfaces exclusively through semantic **Layer Tokens** + crisp `1px` borders — never blurred glass or floating card drop shadows (reserve subtle shadow strictly for transient menus, tooltips, and popovers):
  - `background` -> `layer-01` -> `layer-02` -> `layer-03`, paired with `field-01`/`field-02` and `border-subtle-00`/`01`/`02` + `border-strong-01`.
- **4 Official Themes (Inline-Themeable per Zone):**
  - **White (`white`, default light):** `background = #FFFFFF`, `layer-01 = #F4F4F4`, `layer-02 = #FFFFFF`, `text-primary = #161616`, `text-secondary = #525252`, `border-subtle-01 = #E0E0E0`, `interactive = #0F62FE`.
  - **Gray 10 (`g10`, soft light):** `background = #F4F4F4`, `layer-01 = #FFFFFF`, `layer-02 = #F4F4F4`.
  - **Gray 90 (`g90`, low-light dark):** `background = #262626`, `layer-01 = #393939`, `layer-02 = #525252`.
  - **Gray 100 (`g100`, high-contrast dark):** `background = #161616`, `layer-01 = #262626`, `layer-02 = #393939`, `text-primary = #F4F4F4`, `text-secondary = #C6C6C6`, `border-subtle-01 = #393939`, `interactive = #4589FF`.
- **Status & Actions:** `button-primary #0F62FE`, `button-secondary #393939`, `button-danger #DA1E28`; `support-error #DA1E28`, `support-success #198038`, `support-warning #F1C21B`, `support-info #0043CE`.

---

## 3. Typography Weights, Scale & Cross-OS Fallbacks

- **Font Family:** `IBM Plex Sans` (`IBM Plex Mono` for code/IDs/metrics, `IBM Plex Serif` for editorial); bundled OFL fallbacks **`Inter`** or **`Source Sans 3`** (`Liberation Mono` for mono, `Source Serif 4` for serif). **Font-Conflict Precedence:** `IBM Plex Sans` / `Inter` / `Source Sans 3` always override generic font bans.
- **Productive (`-01`, Dense Apps/Dashboards) vs. Expressive (`-02`, Editorial/Marketing):**
  - Default to **Productive** for tools and data tables: `heading-05 32/40 Regular`, `heading-04 28/36 Regular`, `heading-03 20/28 Regular`, `heading-02 16/22 Semibold`, `heading-01 14/18 Semibold (+0.16px)`, `body-compact-01 14/18 Regular`, `body-01 14/20 Regular`, `label-01 12/16 Regular (+0.32px)`, `helper-text-01 12/16 Regular`, `code-01 12/16 Mono`. Use tabular numerals on every metric/table column.

---

## 4. Iconography, Shapes & Component Idioms

- **IBM Design Language Icons:** Crisp geometric `1px`–`1.25px` stroke icons at explicit Carbon sizes (`16px` buttons/tables/inline, `20px` UI Shell/inputs, `24px`/`32px` headers/empty states).
- **Architectural Sharpness (`0px` Corners Everywhere):**
  - `Buttons, Inputs, Tiles, Data Tables, Modals, Notifications, Dropdowns`: **`0px`** sharp 90-degree corners.
  - `Tags / Status Pills / Toggle Tracks / Radios`: `9999px` pill/circle **solely** for compact status tags, toggle switches, and radio dots.
- **Signature Carbon Controls:**
  - **Buttons (`0px` radius, `32/40/48/64px` heights):** **Left-aligned label** (`16px` leading inset) with optional **right-aligned `16px` icon** — unmistakable Carbon button signature.
  - **Text Inputs (`0px` radius):** `field-01` surface fill + `1px` bottom `border-strong-01` underline (no 4-sided box outline at rest) + `label-01` stacked `8px` above.
  - **Data Tables:** `48px` integrated toolbar (Search + Filter + Primary Action), selectable rows (`32/40/48px`), sortable column headers, `1px` horizontal borders, monospace/tabular numbers, bottom pagination bar.
  - **Tiles (Card Equivalent):** Flat `layer-01`, `0px` radius, `16px` padding, aligned strictly to the 2x grid.
  - **Inline Notifications:** `0px` container, `1px` perimeter stroke, **`3px` left status bar** (`support-*`) — explicit Carbon specification.

---

## 5. Anti-Patterns / Never Mix Checklist

- **NEVER** add `8px`, `12px`, or `26px` rounded corners to Carbon buttons, tiles, inputs, modals, or tables (`0px` sharpness is non-negotiable except compact tags/toggles).
- **NEVER** center-align button labels or omit the signature left-label / right-icon Carbon button geometry.
- **NEVER** use translucent glassmorphism, frosted Acrylic/Liquid Glass blur, or soft floating drop shadows on Carbon tiles and panels.
- **NEVER** draw 4-sided rounded input boxes at rest (Carbon inputs use `field-01` fill + `1px` bottom `border-strong-01` border).
- **NEVER** omit the `48px` `UI Shell` header or mix consumer mobile chrome (iOS/Android status bars, FABs) into an enterprise Carbon dashboard.
