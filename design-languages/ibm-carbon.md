# IBM Carbon Design System (v11) — Native Platform Guide

> **On-Demand Guide:** Load **only** when the user explicitly requests IBM Carbon or enterprise Swiss-grid data-dense styling.  
> **Official Reference:** `carbondesignsystem.com` (Carbon v11 Themes, Layer Tokens, UI Shell, 2x Grid, IBM Plex Typography, Data Tables).

---

## 1. Philosophy & Visual Signature

Carbon v11 is **open, industrial, Swiss-editorial engineering precision**. Built for mission-critical enterprise software, cloud consoles, financial analytics, and developer platforms, Carbon eliminates decorative fluff — replacing rounded corners, frosted glass, and floating drop shadows with **sharp `0px` geometry**, a **strict `8px` 2x 16-column grid**, **IBM Plex typography**, and a **semantic Layering Model** (`background` -> `layer-01` -> `layer-02` -> `layer-03`).

- **Sharp Architectural Restraint (`0px` Everywhere):** Buttons, tiles, inputs, dropdowns, modals, notifications, and data tables have strict **`0px` 90-degree corners**. Only compact status tags, toggle switches, and radio buttons are rounded (`9999px`).
- **Inline Theming & Persistent Shell:** Carbon cleanly pairs an inline-themed dark `UI Shell` global header (`g100` `#161616`, `48px` tall) over a light (`white` / `g10`) or dark (`g90` / `g100`) content workspace.
- **Data Is the Hero:** Numeric tables, time-series charts, status notifications, and structured filters take center stage with tabular/monospace figures and generous horizontal alignment discipline.

---

## 2. Layout & Navigation Decision Matrix

| App Archetype | Viewport / 2x Grid | UI Shell Configuration | Content Topology |
| :--- | :--- | :--- | :--- |
| **Enterprise Console / Dashboard** *(Cloud, Ops, Security, Telemetry)* | `1440 x 900` or `1584+` Max (16 cols, `32px` gutter or `16px` condensed, `16–24px` margin) | Persistent `48px` `g100` **Global Header** + `256px` left **`SideNav`** (`48px` collapsed rail) + optional right inspector panel. | Crisp page header with breadcrumb + `heading-04/05` + primary `0px` action button; row of flat `layer-01` KPI tiles (`1px` subtle gaps) above full-width charts & selectable Data Table. |
| **Data-Dense Table / Admin** *(Billing, Inventory, Audit Logs)* | `1440 x 900` | `48px` Global Header + `48px` collapsed icon rail (maximizes horizontal table space!). | Integrated `DataTable` with `48px` toolbar (search + filter + primary action), selectable rows (`32`/`40`/`48px`), sort headers, inline editing, and pagination bar. |
| **Multi-Step Workflow / Form** *(Provisioning, Configuration)* | `1280 x 800` | `48px` Global Header + vertical `ProgressIndicator` left rail or horizontal step bar. | Narrow readable column (`6–8` cols), stacked `label-01` + `field-01` bottom-bordered inputs, clear inline notification banners, bottom-anchored `Cancel` / `Primary` `0px` buttons. |
| **Editorial / Docs / Marketing** *(Expressive `-02` Mode)* | `1440 x 900` (16 cols) | `48px` Global Header with horizontal nav links (no `SideNav` needed). | Asymmetric 2x grid sections using Carbon **Expressive (`-02`)** larger type scale, high-contrast full-bleed `g100` bands alternating with `white` / `g10`. |
| **Responsive Small** *(`320–671px`)* | `390 x 844` (4 cols, `16px` gutter) | `48px` Header with hamburger toggle opening slide-over `SideNav` drawer. | Single-column flat `layer-01` tiles; tables convert to horizontal scroll or structured key-value rows. *(No iOS/Android hardware status bar mockups unless explicitly asked for a mobile app wrapper.)* |

- **2x Grid Breakpoints (`8px` mini-unit / `4px` sub-unit):** `Small 320–671px` (4 cols) | `Medium 672–1055px` (8 cols) | `Large/XLarge 1056–1583px` (16 cols) | `Max >= 1584px` (16 cols, `24px` margin).

---

## 3. FigCraft 0.21.0 Material & Geometry Recipes

### A. Signature Left-Label / Right-Icon Carbon Button (`0px`)
```json
{
  "height": 40,
  "minWidth": 160,
  "cornerRadius": 0,
  "layout": "horizontal",
  "mainAlign": "spaceBetween",
  "crossAlign": "center",
  "padding": [0, 16, 0, 16],
  "fills": [{"type": "solid", "color": "#0F62FE"}]
}
// Label aligned LEFT (16px inset); optional 16px icon aligned RIGHT. Heights: sm 32, md 40, lg 48, xl 64.
```

### B. Bottom-Bordered `field-01` Text Input (`strokeSides: [0,0,1,0]`)
```json
{
  "height": 40,
  "cornerRadius": 0,
  "fills": [{"type": "solid", "color": "#F4F4F4"}],
  "strokes": [{"type": "solid", "color": "#8D8D8D"}],
  "strokeSides": [0, 0, 1, 0],
  "strokeWeight": 1,
  "padding": [0, 16, 0, 16]
}
// Focus state: swap to 4-sided 2px perimeter ring -> strokeSides: [2,2,2,2], color: "#0F62FE" (strokeAlign: "inside")
```

### C. Inline Notification (`3px` Left Status Bar) & `SideNav` Active Item
```json
// Inline Notification (explicit Carbon spec — sharp 0px + 1px perimeter + 3px left accent bar)
{
  "cornerRadius": 0,
  "fills": [{"type": "solid", "color": "#EDF5FF"}],
  "strokes": [{"type": "solid", "color": "#A6C8FF"}],
  "strokeSides": [1, 1, 1, 3],
  "strokeWeight": 1,
  "padding": [12, 16, 12, 16]
}
// SideNav active item: strokeSides [0, 0, 0, 3], strokeLeftWeight: 3, color: "#0F62FE", fill: layer-01/hover
```
- **Flat Tiles (Zero Shadows):** `cornerRadius: 0`, `padding: 16`, `fills: layer-01`, separated by grid gutter or `1px` `border-subtle` — **never** add `backgroundBlur`, `glass`, or decorative drop shadows on Carbon cards/tiles.

### D. Enterprise `DataTable` Row & Toolbar Recipe (`0px` Sharp Grid)
```json
// Table row (short: 32, compact: 40, md: 48) — horizontal 1px bottom border ONLY
{
  "height": 48,
  "cornerRadius": 0,
  "layout": "horizontal",
  "crossAlign": "center",
  "padding": [0, 16, 0, 16],
  "fills": [{"type": "solid", "color": "#F4F4F4"}],
  "strokes": [{"type": "solid", "color": "#E0E0E0"}],
  "strokeSides": [0, 0, 1, 0],
  "strokeWeight": 1
}
// Numeric cells: textAlign "right", features {"tnum": true}, code-01 or body-compact-01.
// Batch-action bar (shown on selection): fill "#0F62FE", text "#FFFFFF", height 48, cornerRadius 0.
```
- **Data Visualizations & Icons:** Use crisp flat 1–2px `vector` line/area charts with `1px` horizontal `#E0E0E0` / `#393939` gridlines and tabular axis ticks (never glossy radial gradients). Icons are geometric `1px`–`1.25px` stroke (`16px` inline/buttons/tables, `20px` UI Shell/inputs, `24/32px` headers). Check `icons.libraries` first; otherwise use `vector.generate {svg}` (distinct icon per nav item via `instanceSwap`).

---

## 4. Typography & Color Systems

- **Primary Fonts:** `IBM Plex Sans` (UI), `IBM Plex Mono` (code/IDs/logs), `IBM Plex Serif` (editorial).
- **Cross-OS Bundled OFL Fallbacks:** **`Inter`** or **`Source Sans 3`** (UI), **`Liberation Mono`** (mono), **`Source Serif 4`** (serif). **Font-Conflict Precedence:** `IBM Plex` / `Inter` / `Source Sans 3` always override legacy font bans.

### Productive (`-01`, Apps/Tables) vs. Expressive (`-02`, Editorial/Hero) Type Sets

| Role | Productive (`-01`) Size / Line / Wt | Expressive (`-02`) Size / Line / Wt | Tracking |
| :--- | :--- | :--- | :--- |
| `Display / Hero` | — *(use `heading-05` max in dense UI)* | `heading-07`: `54 / 64` `300` Light | `0px` |
| `Page Hero` | `heading-05`: `32 / 40` `400` Regular | `heading-06`: `42 / 50` `300` Light | `0px` |
| `Section Title` | `heading-04`: `28 / 36` `400` Regular | `heading-05`: `32 / 40` `400` Regular | `0px` |
| `Card / Panel Title` | `heading-03`: `20 / 28` `400` Regular | `heading-04`: `28 / 36` `400` Regular | `0px` |
| `Subhead` | `heading-02`: `16 / 22` `600` Semibold | `heading-03`: `20 / 28` `400` Regular | `0px` |
| `Compact Heading` | `heading-01`: `14 / 18` `600` Semibold | `heading-02`: `16 / 24` `600` Semibold | `+0.16px` |
| `Body (Primary)` | `body-01`: `14 / 20` `400` Regular | `body-02`: `16 / 24` `400` Regular | `+0.16px` / `0px` |
| `Body Compact (Tables)` | `body-compact-01`: `14 / 18` `400` Regular | `body-compact-02`: `16 / 22` `400` Regular | `+0.16px` / `0px` |
| `Label / Helper` | `label-01` / `helper-text-01`: `12 / 16` `400` | `label-02`: `14 / 18` `400` Regular | `+0.32px` / `+0.16px` |
| `Code / Metrics` | `code-01`: `12 / 16` `IBM Plex Mono` (`tnum`) | `code-02`: `14 / 20` `IBM Plex Mono` (`tnum`) | `+0.32px` |

### Complete 4-Theme Token Matrix (`00 - Design System`)

| Token | White (`white`) | Gray 10 (`g10`) | Gray 90 (`g90`) | Gray 100 (`g100`) |
| :--- | :--- | :--- | :--- | :--- |
| `background` | `#FFFFFF` | `#F4F4F4` | `#262626` | `#161616` |
| `layer-01` | `#F4F4F4` | `#FFFFFF` | `#393939` | `#262626` |
| `layer-02` | `#FFFFFF` | `#F4F4F4` | `#525252` | `#393939` |
| `layer-03` | `#F4F4F4` | `#FFFFFF` | `#6F6F6F` | `#525252` |
| `field-01` | `#F4F4F4` | `#FFFFFF` | `#393939` | `#262626` |
| `border-subtle-01` | `#E0E0E0` | `#E0E0E0` | `#525252` | `#393939` |
| `border-strong-01` | `#8D8D8D` | `#8D8D8D` | `#6F6F6F` | `#6F6F6F` |
| `text-primary` | `#161616` | `#161616` | `#F4F4F4` | `#F4F4F4` |
| `text-secondary` | `#525252` | `#525252` | `#C6C6C6` | `#C6C6C6` |
| `interactive` / `button-primary` | `#0F62FE` | `#0F62FE` | `#4589FF` / `#0F62FE` | `#4589FF` / `#0F62FE` |
| `button-secondary` | `#393939` | `#393939` | `#6F6F6F` | `#6F6F6F` |
| `support-error` / `success` | `#DA1E28` / `#198038` | `#DA1E28` / `#198038` | `#FA4D56` / `#42BE65` | `#FA4D56` / `#42BE65` |
| `support-warning` / `info` | `#F1C21B` / `#0043CE` | `#F1C21B` / `#0043CE` | `#F1C21B` / `#4589FF` | `#F1C21B` / `#4589FF` |

---

## 5. Component Blueprints & Interactive States

Wire every `SideNav` / Header / Toolbar icon using `component.addProperty {type: "instanceSwap"}` so sibling destinations stay distinct.

| Component | Exact Anatomy & Sizing | Key States |
| :--- | :--- | :--- |
| **`UI Shell` Global Header** | `48px` tall, `g100` `#161616`, `1px` bottom `#393939`. Left `48 x 48px` menu toggle + `"IBM"` Regular / Product Semibold (`14px`); horizontal links; right `48 x 48px` utility icon buttons. | **Hover:** `#353535`. **Active Link:** `3px` bottom `#0F62FE` bar. |
| **`SideNav` (Left Pane)** | `256px` expanded / `48px` collapsed icon rail, `1px` right `border-subtle-01`. Rows `32px` (or `40px` rail), `padding: [0, 16]`, distinct `16px` icon (`instanceSwap`) + `14px` label. | **Selected:** `layer-01` hover tint + `3px` left `#0F62FE` bar (`strokeLeftWeight: 3`). |
| **Buttons (`0px` Radius)** | Heights `sm 32`, `md 40`, `lg 48`, `xl 64px`; **left-aligned label** (`16px` inset) + optional **right-aligned `16px` icon** (`mainAlign: "spaceBetween"`). | **Primary `#0F62FE` / Secondary `#393939` / Tertiary (1px `#0F62FE` outline) / Ghost / Danger `#DA1E28`**. Hover `#0353E9`, Focus `2px` inner `#FFFFFF` + outer `#0F62FE`. |
| **Text Input (`field-01`)** | `40px` tall (`sm 32`, `lg 48`), `label-01` `8px` above, `0px` radius, `field-01` fill, `1px` bottom `border-strong-01` underline (`strokeSides: [0,0,1,0]`). | **Focus:** `2px` `#0F62FE` perimeter ring. **Invalid:** `2px` `#DA1E28` ring + error icon + helper copy. **Disabled:** `#F4F4F4` + `#C6C6C6`. |
| **Enterprise `DataTable`** | `48px` top toolbar (expandable search + filter + gear + primary `0px` button). Header row `48px` `layer-02`/`accent` bold; body rows `32/40/48px`, `1px` bottom `border-subtle-01`, numeric columns **right-aligned** (`tnum`). Footer: `48px` pagination (`Items per page` + page jump + `< / >`). | **Batch Action Bar:** Slides over toolbar in `#0F62FE` with `"N items selected"` + Cancel/Export/Delete when checkboxes active. **Sort:** Leading/trailing directional caret. **Inline Edit:** Active cell renders `field-01` focus input. |
| **Tiles (Card Equivalent)** | `0px` radius, `padding: 16`, flat `layer-01` (nested inside `layer-01` -> step up to `layer-02`!), zero decorative shadows. | **Clickable Tile:** `1px` hover border + bottom-right arrow icon. **Selectable:** Top-right checkbox + `#0F62FE` `2px` ring. |
| **Inline Notification** | `0px` radius, `1px` perimeter tinted border, **`3px` left status bar**, leading `20px` status icon, bold title + regular message, trailing `16px` close `×`. | Info / Success / Warning / Error tinted variants across Light & Dark themes. |
| **Status Tag (Pill Exception)** | `24px` tall, `9999px` pill radius, `padding: [0, 8]`, `12px` Regular, optional `12px` icon. | Low/high-contrast semantic tag colors (`gray`, `blue`, `green`, `yellow`, `red`, `teal`). |
| **Modal (`0px`)** | `0px` radius, `layer-01`, sharp header + body + full-width bottom button bar (50/50 split: Secondary `#393939` left, Primary `#0F62FE` right, `64px` `xl` height). | **Overlay:** `#161616A6` dim scrim. |

---

## 6. Concrete Do vs. Don't Pairs

| Do (Native IBM Carbon v11) | Don't (Generic / Cross-OS Defect) |
| :--- | :--- |
| Keep **`0px` sharp corners** on buttons, tiles, inputs, modals, and data tables (pill only for Tags/Toggles). | Do NOT add `8px`, `12px`, or `26px` rounded corners to Carbon tiles, buttons, or inputs. |
| **Left-align button labels** (`16px` inset) with an optional **right-aligned `16px` icon**. | Do NOT center-align short pill button labels like consumer web/mobile kits. |
| Use **`field-01` + `1px` bottom `border-strong-01`** inputs (`strokeSides: [0,0,1,0]`) and stepped `layer-01/02/03` surfaces. | Do NOT draw 4-sided rounded input boxes, frosted glassmorphism, or soft drop shadows on Carbon tiles. |
| Include the **`48px` `g100` `UI Shell` header** + `SideNav` with distinct `instanceSwap` icons and `3px` `#0F62FE` active bar. | Do NOT omit the UI Shell, repeat one placeholder icon across nav rows, or wrap enterprise dashboards in phone chrome. |
| Include `48px` table toolbar, right-aligned `tnum` numeric columns, batch-action bar, and pagination on `DataTable`. | Do NOT turn enterprise data lists into 3-equal floating rounded card grids with dead whitespace. |
