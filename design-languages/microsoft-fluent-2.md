# Microsoft Fluent 2 (WinUI 3 & Fluent UI React v9) — Native Platform Guide

> **On-Demand Guide:** Load **only** when the user explicitly requests Microsoft Fluent 2, Windows 11, WinUI 3, or Fluent UI React v9 styling.  
> **Official Reference:** `fluent2.microsoft.design` & `learn.microsoft.com/windows/apps/design/` (WinUI 3, Mica/Acrylic, Title Bar, NavigationView, Typography, Elevation).

---

## 1. Philosophy & Visual Signature

Fluent 2 is designed for **calm, focused, daylight-inspired desktop and productivity craft**. It bridges the gap between cold sterile enterprise forms and noisy consumer apps by combining a **warm, wallpaper-tinted Mica shell**, **crisp `1px` elevation strokes**, **layered rounded corners (`8px` panels / `4px` controls)**, and **meaningful imagery or data visualizations** on rich flagship apps (Windows 11 Weather, Photos, Store, Copilot).

- **Two Distinct Sub-Targets — Never Conflate Them:**
  - **WinUI 3 (Windows 11 Native Desktop):** Full `AppWindowTitleBar` with right-aligned OS caption buttons (`─`, `□`, `✕`), collapsible `NavigationView` over Mica, `8px` outer rounded window frame, inset `8px` top-left workspace corner.
  - **Fluent UI React v9 (Browser / Microsoft 365 Web):** Responsive 12-column grid with Suite/App header + collapsible rail — **NO** fake Windows minimize/maximize/close caption buttons inside a web page.
- **Rich Flagship Apps ≠ Settings Lists:** Utility/Settings screens use calm `SettingsExpander` rows, whereas rich apps (Weather, Store, Media, Analytics) lead with an **atmospheric hero banner** + dense **multi-column Bento grid** + embedded charts/maps that fill the desktop viewport purposefully with zero dead bottom voids.

---

## 2. Layout & Navigation Decision Matrix

| App Archetype | Viewport / Shell | Layout Topology (Fill Viewport!) |
| :--- | :--- | :--- |
| **Rich Flagship Desktop** *(Win11 Weather, Store, News, Copilot)* | `1280 x 800` or `1440 x 900` WinUI 3 window (`AppWindowTitleBar` `48px` with search + `NavigationView` `240px` / `48px` rail) | **Row 1:** Full-width **atmospheric gradient/image hero card** (e.g., `200–240px` tall sky/photo banner + hero temp + live hourly area curve embedded cleanly). **Row 2:** Asymmetric Bento `layout: "grid"` (`2fr 1fr` or 3–4 cols): radar/map panel, radial wind/compass & UV gauges, 7-day breakdown — **zero dead bottom void** (`<= 15%` empty space). |
| **Utility / Settings Desktop** *(Windows Settings, System Tools)* | `1280 x 800` WinUI 3 window + `260px` `NavigationView` | Single centered column (`maxWidth: 1000px`), `SettingsCard` / `SettingsExpander` rows (`64–72px` tall, `8px` radius, `4px` vertical stack gap). |
| **Productivity / Data Workspace** *(Excel-adjacent, Dev tools, Admin)* | `1440 x 900` WinUI 3 (`Compact` density: `24–28px` controls) | Top `40px` `CommandBar` + left `48px` compact icon rail + split data table / detail inspector pane (`1px` hairline dividers). |
| **Fluent UI React v9 (Web)** | `1440 x 900` (12 cols, `24px` margin, `16px` gutter) | `48px` web Suite Header + collapsible left rail (no OS caption controls!) + responsive card grid. |
| **Fluent 2 Mobile / Responsive Small** *(Cross-OS mobile comparison)* | `402 x 874` / `412 x 915` (top bar `56–58px` starting at `y: 0` w/ safe area + bottom tab bar `68px` w/ `3 x 28px` active pill indicator; **NO** Win11 caption controls) | Single-column scroll stack (`16px` outer margin & uniform `16px` card padding): beveled `AutoSuggestBox` (`strokeSides: [1,1,1.5,1]`), atmospheric hero banner + 2-col Bento grid (`12px` gap) + radar card. |

- **Windows 11 Title Bar Chrome (`AppWindowTitleBar`, Mandatory for WinUI 3):**
  - `32px` standard (or `48px` tall when hosting `AutoSuggestBox` search/tabs).
  - Left: `40px` hamburger toggle (if pane collapsible) + optional `32px` Back button + `16px` app icon + `12px` Regular app title.
  - Center (optional): `32px`-tall `AutoSuggestBox` search input (`maxWidth: 420px`, `4px` radius).
  - **Right (strictly locked):** Three `46 x 32px` caption buttons — Minimize (`─`), Maximize/Restore (`□`), Close (`✕`, hover `#C42B1C` fill + white glyph).
- **Density Modes (`4px` micro / `8px` structural):** `Standard` (`32px` controls, `40px` nav rows, `16–24px` padding) | `Compact` (`24–28px` controls, `32px` rows, `8–12px` gaps) | `Touch` (`40–44px` controls).

---

## 3. FigCraft 0.21.0 Material & Geometry Recipes

### A. Mica Shell Backdrop + Inset Rounded Workspace
```json
// Outer Win11 Window Frame (Mica — subtly tinted neutral, NEVER sterile flat #F0F0F0)
{
  "width": 1280, "height": 800,
  "cornerRadius": 8,
  "fills": [{
    "type": "linearGradient",
    "from": [0, 0], "to": [1, 1],
    "stops": [
      {"position": 0.0, "color": "#EEF2F7"},
      {"position": 0.5, "color": "#F3F3F5"},
      {"position": 1.0, "color": "#F6F4F2"}
    ]
  }],
  "strokes": [{"type": "solid", "color": "#0000001A"}],
  "strokeWeight": 1,
  "strokeAlign": "inside"
}
// Inset content workspace (sits right of NavigationView, below TitleBar)
{
  "cornerRadius": [8, 0, 0, 0],
  "fills": [{"type": "solid", "color": "#FFFFFF80"}],
  "strokes": [{"type": "solid", "color": "#0000000F"}],
  "strokeSides": [1, 0, 0, 1],
  "strokeWeight": 1
}
```
*(Dark mode Mica gradient: `#1C2026` -> `#202022` -> `#232120`, workspace `#272727B3`, border `#FFFFFF14`.)*

### B. Transient Acrylic Surface (Flyouts, Context Menus, Command Palettes ONLY)
```json
{
  "cornerRadius": 8,
  "fills": [{"type": "solid", "color": "#FCFCFCCF"}],
  "strokes": [{"type": "solid", "color": "#00000014"}],
  "strokeWeight": 1,
  "effects": [
    {"type": "backgroundBlur", "radius": 30},
    {"type": "dropShadow", "color": "#00000024", "offset": [0, 8], "radius": 16, "spread": 0}
  ]
}
```

### C. Signature WinUI 3 Card, Input Bevel & Desktop Atmospheric Hero Banner
```json
// Standard Fluent Card (1px hairline elevation stroke — crisp, calm)
{
  "cornerRadius": 8,
  "fills": [{"type": "solid", "color": "#FFFFFF"}],
  "strokes": [{"type": "solid", "color": "#00000010"}],
  "strokeWeight": 1,
  "effects": [{"type": "dropShadow", "color": "#0000000A", "offset": [0, 1], "radius": 2, "spread": 0}]
}
// WinUI 3 TextBox / AutoSuggestBox (rest = subtle darker bottom bevel; focus = 2px brand bottom bar)
{
  "height": 32, "cornerRadius": 4,
  "fills": [{"type": "solid", "color": "#FFFFFF"}],
  "strokes": [{"type": "solid", "color": "#0000001F"}],
  "strokeSides": [1, 1, 1.5, 1]
}
// Rich Weather Hero Banner Card (fills top row with sky depth + hourly curve inside — NO nested mini-cards!)
{
  "cornerRadius": 8,
  "fills": [{
    "type": "linearGradient",
    "from": [0, 0], "to": [1, 1],
    "stops": [
      {"position": 0.0, "color": "#1E5689"},
      {"position": 0.6, "color": "#2E74B5"},
      {"position": 1.0, "color": "#4E92C9"}
    ]
  }]
}
```
- **Micro-Visualizations:** Use smooth SVG `vector` area/line curves for hourly temperature trends, `ellipse` `arcStart`/`arcSweep`/`arcInner` for wind compasses/UV dials, and layered map grid/contour paths for radar — never text-only metric boxes or 2-oval blobs.
- **Fluent System Icons:** `16px` (inline/buttons/tables) and `20px` (nav/toolbar), rounded-cap `1.5px` stroke (`Regular` rest, `Filled` active). Check `icons.libraries` first; otherwise pull offline from bundled `tabler` (`outline`/`filled`) or `phosphor` via `scripts/get-icon.*` -> `vector.generate {svg}` and bind child `VECTOR`s.

---

## 4. Typography & Color Systems

- **Primary Font:** `Segoe UI Variable` (`Display`, `Text`, `Small` optical sizes) on Windows; **`Inter`** bundled OFL fallback on macOS/Linux. Monospace: `Cascadia Mono` -> **`Liberation Mono`**. **Font Rule:** Use `Segoe UI Variable` when installed; use `Inter` strictly as a missing-OS-font fallback (never as a default custom-design choice).

### Windows / Fluent 2 Type Ramp (`features: {"tnum": true}` on metrics & tables)

| Style | Size / Line | Weight | Optical Role | Primary Use |
| :--- | :--- | :--- | :--- | :--- |
| `Display` | `68 / 92` | `600` Semibold | Display | Hero numbers, flagship banners |
| `Large Title` | `40 / 52` | `600` Semibold | Display | Splash / hero view titles |
| `Title 1` | `28 / 36` | `600` Semibold | Display | Page headers (`"San Francisco, CA"`) |
| `Title 2` | `24 / 32` | `600` Semibold | Display | Secondary section heroes |
| `Subtitle` | `20 / 28` | `600` Semibold | Display | Card / panel group titles |
| `Body Large` | `18 / 24` | `400` Regular | Text | Lead copy, callouts |
| `Body Strong` | `14 / 20` | `600` Semibold | Text | Card headings, primary buttons, active nav |
| `Body` | `14 / 20` | `400` Regular | Text | Default UI text, nav items, inputs |
| `Caption 1` | `12 / 16` | `400` Regular | Small | Title bar app label, timestamps, secondary notes |
| `Caption 2` | `10 / 14` | `400` Regular | Small | Compact badges, chart axis ticks |

### Semantic Light & Dark Color Tokens (`00 - Design System`)

> **Binding Rule:** Create these in the canonical `"Color"` collection with exact modes `["Light", "Dark"]` (always specify **both** modes explicitly, plus `onBrand` and derived `{alpha}` tokens). Bind every fill, stroke, text color, gradient stop, and `icons.insert` child `VECTOR` via `{$var: ...}` / `variable.bind` — never copy raw hex literals onto screens.

| Token | Light Mode | Dark Mode | Role |
| :--- | :--- | :--- | :--- |
| `micaBase` / `neutralBg3` | `#F3F3F5` | `#202022` | Window frame & `NavigationView` backdrop |
| `neutralBg2` | `#F9F9FA` | `#272729` | Workspace / secondary layer |
| `neutralBg1` | `#FFFFFF` | `#2D2D30` | Elevated cards, expanders, inputs |
| `neutralBgSubtleHover` | `#0000000A` | `#FFFFFF0F` | Rest-to-hover nav/button fill |
| `neutralStroke2` (cards) | `#00000010` | `#FFFFFF14` | Crisp `1px` card border |
| `neutralStroke1` (controls) | `#00000024` | `#FFFFFF24` | Button/input perimeter stroke |
| `neutralFg1` / `Fg2` / `Fg3` | `#242424` / `#616161` / `#8A8A8A` | `#FFFFFF` / `#D6D6D6` / `#9E9E9E` | Text hierarchy |
| `brandBg` / `brandFg1` | `#0F6CBD` / `#0F6CBD` | `#115EA3` / `#479EF5` | Primary accent |
| `statusSuccess` / `Warning` / `Danger` | `#107C10` / `#9D5D00` / `#C42B1C` | `#54B054` / `#FCE100` / `#FF99A4` | Semantic states |

---

## 5. Component Blueprints & Interactive States

> **CRITICAL — `NavigationView` Icon Swap Rule:** Build `NavItem` with `component.addProperty {id, name: "Icon", type: "instanceSwap", layer, preferred: [<distinct icon ids>]}` (or place distinct named SVG vectors per item). **NEVER** ship one hardcoded House icon across sibling items.

| Component | Exact Anatomy & Sizing | Key States |
| :--- | :--- | :--- |
| **`NavigationView` Item** | `36–40px` tall, `4px` radius, `padding: [0, 12]`, `gap: 12`, `margin: [2, 8]`. Leading **`16–20px` distinct icon slot (`instanceSwap`)** + `14px` label. | **Rest:** Transparent, `Regular` icon. **Hover:** `neutralBgSubtleHover`. **Selected:** `neutralBgSubtleHover` + **`3 x 16px` vertical `#0F6CBD`/`#479EF5` pill bar** on leading edge (`x: 0`) + **filled** active icon + `Body Strong`. |
| **Accent & Secondary Button** | `32px` tall, `4px` radius, `padding: [0, 12]`, `14px` Medium/Semibold label (optional `16px` icon, `gap: 6`). | **Primary:** `brandBg` fill + white text + `strokeBottomWeight: 1.5` darker bevel. **Secondary:** `neutralBg1` + `strokeSides: [1,1,1.5,1]`. **Disabled:** `0.45` opacity. |
| **Text Input / `AutoSuggestBox`** | `32px` tall, `4px` radius, `padding: [0, 10]`, `neutralBg1` + bottom bevel (`strokeSides: [1,1,1.5,1]`), trailing `16px` search icon. | **Focus:** `strokeBottomWeight: 2` in `brandBg` (unmistakable WinUI 3 focus bar). |
| **Settings Card / Expander** | `64–72px` tall, `8px` radius, `padding: [16, 20]`, `neutralBg1`, `1px neutralStroke2`, leading `20px` icon, title (`Body`) + muted subtitle (`Caption 1`), trailing control. | **Hover:** Subtle luminance shift (`neutralBgSubtleHover`). **Expanded:** `1px` top hairline revealing inner options. |
| **Bento Metric / Chart Card** | `8px` radius, `padding: 16`, `neutralBg1` + `1px neutralStroke2` + `shadow2`. Header (`Body Strong`) + KPI (`Title 1`, `tnum`) + **embedded sparkline / `arc` gauge / range bar**. | **Hover:** Border tightens subtly; click drills into detail view. |
| **CommandBar / Toolbar** | `40px` tall horizontal bar, `16px` icon + `14px` label actions, `1px` vertical `20px` group dividers, trailing `...` overflow. | **Hover:** `4px` rounded subtle fill. |
| **Toggle Switch** | `40 x 20px` pill track (`9999px`), `12px` circular thumb, optional `"On"` / `"Off"` `Body` label. | **Off:** `1px neutralStrokeAccessible` + empty track. **On:** `brandBg` fill + white thumb. |
| **ContentDialog / Modal** | `8px` radius, `maxWidth: 540px`, `neutralBg1`, `1px neutralStroke2`, `shadow64`. Bottom action footer (`neutralBg2`, `padding: [20, 24]`) with right-aligned Primary + Secondary buttons. | **Backdrop:** `#0000004D` dim scrim. |

---

## 6. Concrete Do vs. Don't Pairs

| Do (Native Fluent 2 / WinUI 3) | Don't (Generic / Cross-OS Defect) |
| :--- | :--- |
| Bind every `NavigationView` item to a **distinct icon** via `instanceSwap` (Sun/Home, Calendar, Map, Leaf, Bookmark, Gear). | Do NOT hardcode one House icon inside `NavItem` and repeat it on all 6 sidebar destinations. |
| Build rich flagship apps (Weather, Store, Media) with an **atmospheric hero banner + embedded curve + Bento grid filling the viewport**. | Do NOT turn Windows Weather into a sterile gray Settings page with `> 25%` dead empty whitespace at the bottom. |
| Include the full Windows 11 `AppWindowTitleBar` + right-aligned `46 x 32px` Minimize/Maximize/Close buttons on WinUI 3 desktop. | Do NOT omit window chrome on WinUI 3 or leak macOS red/yellow/green left traffic lights. |
| Keep controls crisp (`4px` radius), cards restrained (`8px` radius), `1px` hairline strokes + Mica gradient backdrop. | Do NOT use `24–32px` mobile pill cards, thick drop shadows, or nested bordered hourly mini-cards inside a bordered card. |
| Use `strokeSides: [1, 1, 1.5, 1]` beveled inputs with `2px` bottom brand focus bar + `3 x 16px` nav indicator. | Do NOT use flat uniform gray web boxes with missing active/focus signifiers. |
| Keep mobile top bars consistent across sibling roots (same title size, `y: 0` start, hamburger rule), size `Acrylic` timeline tracks with `sizingH: "fill"` (`>= 8px` gap to labels), and give selected list rows `4px` radius. | Do NOT ship uniform `1px` flat input borders, stale button layer names, sharp `0px` row highlights inside `8px` cards, or overcrowded timeline pills where text touches the track bar. |
