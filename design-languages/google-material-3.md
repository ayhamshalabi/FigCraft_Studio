# Google Material 3 Expressive (Material You) — Native Platform Guide

> **On-Demand Guide:** Load **only** when the user explicitly requests Google Material 3, Material You, Pixel, or Android M3 styling.  
> **Official Reference:** `m3.material.io` (Material 3 Expressive, Tonal Surfaces, 30-Style Typography, Expanded Shape Library, Dynamic Color, Navigation).

---

## 1. Philosophy & Visual Signature

Material 3 Expressive shifts UI from sterile minimalism to **personal, emotionally engaging, high-legibility clarity**. Inspired by Google's research showing that bold shape contrast, springy rhythm, and color hierarchy guide the eye faster, an authentic M3 Expressive screen feels **alive, rounded, warm, and unmistakably Android** — never like a flat gray clone of iOS.

- **Tonal Depth Instead of Heavy Shadows:** Hierarchy comes from **Dynamic Color** tonal containers extracted from a cohesive seed hue (`surface` -> `surfaceContainerLowest`..`Highest`), not thick drop shadows or glass blur.
- **Playful Geometric Contrast:** Combine generous `28–32dp` hero cards, `9999dp` pill buttons/chips, and distinctive **organic/scalloped shapes** (clover, arch, sunny burst, cookie) for featured icons, avatars, or hero widgets — keeping dense lists calm and scannable.
- **Emphasized Type Rhythm:** Pair crisp **Baseline** `Regular` body copy with unmistakable **Emphasized** `Medium`/`Semibold`/`Bold` variable display headers and key numbers so users scan screens in milliseconds.
- **Flexible Containment:** Never nest boxed white mini-cards inside a boxed gray card. Place items either on clean stepped tonal tiles OR inside a single unified rounded container separated by subtle spacing.
- **The Android Slop Test:** Would a fluent Android user trust this screen, or spot an *"iOS app wearing Android's skin"* (Cupertino switches/dialogs, phone bottom bar stretched across a tablet, or content colliding with status/IME/gesture insets)? Honor Material 3 adaptive navigation, `48 x 48dp` targets with `>= 8dp` spacing, and predictive system Back.

---

## 2. Layout & Navigation Decision Matrix

Adapt layout topology cleanly to window size classes and app archetype — never copy an iOS wireframe.

| App Archetype | Viewport / Grid | Navigation Shell | Content Topology |
| :--- | :--- | :--- | :--- |
| **Expressive Utility** *(Pixel Weather, Clock, Recorder)* | Compact `412 x 915` (4 cols, `16dp` margin/gutter) | Edge-to-edge scrolling canvas + compact top pill search/switcher bar (`56dp`) + minimal bottom bar or floating action/toolbar. | Large expressive hero (`surfaceContainer` or color-washed organic card with **curved temp sparkline** or weather illustration), followed by **asymmetric Bento tiles** (`layout: "grid"`, `2 cols`, mixed `28dp` / `pill` / `scalloped` shapes) with radial UV/wind gauges. |
| **Multi-Destination Mobile** *(Gmail, Photos, Maps, Budgeting)* | Compact `412 x 915` | **Flexible bottom Navigation Bar** (`64–80dp` + `24dp` gesture area), 3–5 destinations, `64 x 32dp` `secondaryContainer` active pill + filled icon. Optional `56dp` FAB (`16dp` radius) anchored bottom-right. | `64dp` Small/Center or `112–152dp` Medium/Large collapsing Top App Bar (shifts `surface` -> `surfaceContainer` on scroll); `24dp` cards or clean inset tonal lists. |
| **Settings / Lists** *(Android Settings, Account)* | Compact `412 x 915` | Collapsing Large Top App Bar (`152dp`) with back arrow left. | Clean grouped `20–24dp` `surfaceContainerHigh` blocks OR crisp full-width `56–72dp` rows with leading `24dp` Material Symbol, `Body Large` title, `Body Medium` muted summary, trailing toggle/value. |
| **Foldable / Tablet** *(Medium `600–839dp`)* | `840 x 1180` / `768 x 1024` (8 cols, `24dp` margin/gutter) | **`80dp` left Navigation Rail** with optional top `56dp` FAB (`16dp` radius) + centered pill active indicators. | Dual-pane supporting/detail split (`45% / 55%` or list + detail pane), generous `24dp` inner padding. |
| **Expanded Tablet / Desktop** *(`>= 840dp`)* | `1280 x 800` (12 cols, `24dp` margin/gutter) | Permanent or modal **Navigation Drawer** (`360dp` expanded) or Navigation Rail. | Multi-column Bento grid filling viewport width with `primaryContainer` focal anchor and tonal surface separation. |

- **Stock Android 17 Hardware Chrome (Mandatory — M3 Expressive):** Build `Chrome/Android-StatusBar` (`412 × 36dp` stock Android 17 / 16 QPR1 Pixel bar) **once as a reusable component on `00 - Design System`** verbatim from `references/os-chrome-and-viz.md` §2B and instantiate it at `(0, 0)` on every screen — bold left clock (`12:30`, `14.5sp` `600` `Roboto` — **NEVER iOS `9:41`**), **centered circular punch-hole camera** (`x: 197, y: 9`, `18 × 18dp` `#000000`), right cluster in **Cellular → Wi-Fi → Battery** order (`16.9 × 11.5` 4 bars + `16 × 11.5` 3-segment angular-edge Wi-Fi + `22 × 12` **solid horizontal pill battery** w/ `1.6 × 4.5` right nub). Never use `spaceBetween` around the cutout or redraw icons per screen. Bottom **gesture bar** (`108 × 4dp`, `9999dp` radius, `8–10dp` from bottom).
- **Hit Targets:** Minimum `48 x 48dp` for every interactive control (even when visual icon is `24dp`).

---

## 3. FigCraft 0.21.0 Material & Geometry Recipes

### A. Tonal Hero Container + Expressive Bento Grid (Zero Shadows, Zero Card-in-Card)
```json
// 2-column Bento grid container
{
  "layout": "grid",
  "gridColumns": 2,
  "columnTracks": ["1fr", "1fr"],
  "columnGap": 12,
  "rowGap": 12,
  "padding": [0, 16, 0, 16]
}
// Expressive hero card (subtle Dynamic Color gradient wash, NO heavy drop shadow)
{
  "cornerRadius": 28,
  "fills": [{
    "type": "linearGradient",
    "from": [0, 0], "to": [1, 1],
    "stops": [
      {"position": 0.0, "color": "#D3E3FD"},
      {"position": 1.0, "color": "#C2E7FF"}
    ]
  }]
}
```

### B. M3 Expressive Organic / Scalloped Shape Badge (`star` / `polygon`)
Use native FigCraft `star` layers for Pixel-Weather-style sunny bursts, scalloped metric badges, and expressive avatars:
```json
{
  "type": "star",
  "width": 148,
  "height": 148,
  "pointCount": 12,
  "innerRadius": 0.84,
  "cornerRadius": 16,
  "fills": [{"type": "solid", "color": "#FFDDB3"}]
}
```
*(Clover/4-lobe container: `pointCount: 4, innerRadius: 0.72, cornerRadius: 28`. Soft cookie/8-lobe badge: `pointCount: 8, innerRadius: 0.82, cornerRadius: 14`.)*

### C. Radial Gauge / UV Meter (`arc`) & Hourly Temperature Curve (`vector`)
```json
// Track arc + value arc (240° dial)
{ "type": "ellipse", "width": 96, "height": 96, "arcStart": 150, "arcSweep": 240, "arcInner": 0.80, "fills": [{"type": "solid", "color": "#E0E2EC"}] }
{ "type": "ellipse", "width": 96, "height": 96, "arcStart": 150, "arcSweep": 110, "arcInner": 0.80, "fills": [{"type": "solid", "color": "#8A5000"}] }
```
- **Hourly Forecast:** Render either **direct vertical columns** on a single `surfaceContainerHigh` `28dp` container (no white sub-boxes!) OR individual un-wrapped tonal chips over `surface` — **never white mini-cards inside a gray outer card**. Pair with a smooth SVG `vector` Bezier temperature sparkline connecting each hour's dot.
- **Material Symbols:** `24dp` viewBox, uniform `1.8–2px` stroke (**outlined** resting, **filled with clean interior cutouts** active — e.g., Calendar header + inner cutout day grid, never a solid black square!). Check `icons.libraries` first; otherwise pull offline from bundled `phosphor` (`regular`/`fill`/`duotone`) or `tabler` (`outline`/`filled`) via `scripts/get-icon.*` -> `vector.generate {svg}` and bind child `VECTOR`s.

---

## 4. Typography & Color Systems

- **Primary Font:** `Roboto Flex` / `Roboto` (bundled OFL in FigCraft) or `Noto Sans` for global scripts; optional expressive headline pairing (`Figtree` / `Poppins` bundled OFL). **Font Rule:** `Roboto` / `Noto Sans` apply strictly to Material 3; never default to `Inter` in custom designs.

### Complete 30-Style M3 Expressive Type Ramp (15 Baseline + 15 Emphasized)

| Role | Size / Line | Tracking | Baseline Weight | Emphasized Weight (`fontVariations` / `fontWeight`) |
| :--- | :--- | :--- | :--- | :--- |
| `Display Large` | `57 / 64` | `-0.25dp` | `400` Regular | `500–600` (`wght: 550`) |
| `Display Medium` | `45 / 52` | `0dp` | `400` Regular | `500–600` (`wght: 550`) |
| `Display Small` | `36 / 44` | `0dp` | `400` Regular | `600` (`wght: 600`) |
| `Headline Large` | `32 / 40` | `0dp` | `400` Regular | `600` (`wght: 600`) |
| `Headline Medium` | `28 / 36` | `0dp` | `400` Regular | `600` (`wght: 600`) |
| `Headline Small` | `24 / 32` | `0dp` | `400` Regular | `600` (`wght: 600`) |
| `Title Large` | `22 / 28` | `0dp` | `400` Regular | `600` (`wght: 600`) |
| `Title Medium` | `16 / 24` | `+0.15dp` | `500` Medium | `700` (`wght: 700`) |
| `Title Small` | `14 / 20` | `+0.10dp` | `500` Medium | `700` (`wght: 700`) |
| `Body Large` | `16 / 24` | `+0.50dp` | `400` Regular | `500` (`wght: 500`) |
| `Body Medium` | `14 / 20` | `+0.25dp` | `400` Regular | `500` (`wght: 500`) |
| `Body Small` | `12 / 16` | `+0.40dp` | `400` Regular | `500` (`wght: 500`) |
| `Label Large` | `14 / 20` | `+0.10dp` | `500` Medium | `700` (`wght: 700`) |
| `Label Medium` | `12 / 16` | `+0.50dp` | `500` Medium | `700` (`wght: 700`) |
| `Label Small` | `11 / 16` | `+0.50dp` | `500` Medium | `700` (`wght: 700`) |

*(Use `features: {"tnum": true}` on numeric gauges, clocks, and forecast columns.)*

### Light & Dark Tonal Surface Palette (Example Blue Seed — adapt hue to brand/wallpaper)

> **Binding Rule:** Create these in the canonical `"Color"` collection with exact modes `["Light", "Dark"]` (always specify **both** modes explicitly, including `onPrimary`/`onSecondaryContainer` and derived `{alpha}` tokens). Bind every fill, stroke, text color, gradient stop, and `icons.insert` child `VECTOR` via `{$var: ...}` / `variable.bind` — never copy raw hex literals onto screens.

| Token | Light Mode | Dark Mode (NO `#000000`!) |
| :--- | :--- | :--- |
| `surface` | `#F8F9FF` | `#111318` |
| `surfaceContainerLowest` | `#FFFFFF` | `#0C0E13` |
| `surfaceContainerLow` | `#F2F3FA` | `#191C20` |
| `surfaceContainer` | `#ECEEF4` | `#1D2024` |
| `surfaceContainerHigh` | `#E6E8EE` | `#282A2F` |
| `surfaceContainerHighest` | `#E0E2E8` | `#33353A` |
| `onSurface` / `onSurfaceVariant` | `#191C20` / `#43474E` | `#E2E2E9` / `#C4C6D0` |
| `outline` / `outlineVariant` | `#74777F` / `#C4C6D0` | `#8E9099` / `#43474E` |
| `primary` / `onPrimary` | `#295EA7` / `#FFFFFF` | `#A9C7FF` / `#003063` |
| `primaryContainer` / `onPrimaryContainer` | `#D6E3FF` / `#001B3D` | `#00468C` / `#D6E3FF` |
| `secondaryContainer` / `onSecondaryContainer` | `#DAE2F9` / `#131C2B` | `#3E4759` / `#DAE2F9` |
| `tertiaryContainer` / `onTertiaryContainer` | `#FAD8FD` / `#28132E` | `#573E5C` / `#FAD8FD` |
| `error` / `errorContainer` | `#BA1A1A` / `#FFDAD6` | `#FFB4AB` / `#93000A` |

---

## 5. Component Blueprints & Interactive States

Wire every repeating nav/chip/card icon using `component.addProperty {type: "instanceSwap"}` so sibling destinations stay distinct.

| Component | Exact Anatomy & Sizing | Key States |
| :--- | :--- | :--- |
| **Navigation Bar (Flexible)** | `64–80dp` tall + `24dp` gesture area, `surfaceContainer` fill. Each item: `64 x 32dp` pill indicator (`9999dp` radius, `4dp` gap above `Label Medium 12dp`). | **Rest:** Outlined `24dp` icon + `onSurfaceVariant`. **Active:** `secondaryContainer` pill + **filled** icon (with cutouts!) + `onSurface` / `secondary` label. |
| **Navigation Rail** *(Tablet)* | `80dp` wide, `padding: [12, 0]`, optional `56 x 56dp` FAB (`16dp` radius) top-anchored, `12dp` gap between destinations. | Same pill indicator (`56 x 32dp`) + filled active icon. |
| **Floating Toolbar (Expressive)** | `64dp` tall pill (`9999dp` radius), `surfaceContainerHigh` or `primaryContainer`, floating `16dp` above gesture bar, `shadow [0, 4, 12, #00000026]`, 3–5 icon actions + optional attached circular FAB. | **Hover/Press:** State layer (`8%`/`12%` `onSurface` overlay). |
| **Buttons & Split Button** | Heights: `XS 32dp`, `S 40dp`, `M 56dp`. Radius `9999dp` pill (`padding: [0, 24]`, `gap: 8`). **Split Button:** Primary pill joined by `2dp` gap to a `40dp` chevron segment (`[4, 20, 20, 4]` inner radii). | **Filled / Tonal / Outlined / Text**; **Disabled:** `12%` `onSurface` fill + `38%` text. **Pressed (Expressive):** Radius tightens subtly (`12dp`). |
| **Filter & Assist Chips** | `32dp` tall, `8dp` radius, `padding: [0, 12–16]`, `gap: 8`. | **Rest:** `1px outline`. **Selected:** `secondaryContainer` fill + no stroke + leading `18dp` checkmark. |
| **Segmented Buttons** | `40dp` tall pill (`9999dp`), 2–5 equal segments, `1px outline` outer & internal dividers. | **Selected:** `secondaryContainer` + leading checkmark. |
| **Cards (1 Style per Group)** | Radius `16–28dp` (`Expressive`). Filled (`surfaceContainerHigh`/`Highest`), Elevated (`surfaceContainerLow` + `shadow [0, 1, 3, #0000001F]`), or Outlined (`1px outlineVariant`). **Zero cards inside cards.** | **Pressed:** Tonal state layer (`12%` overlay). |
| **Text Fields (`56dp`)** | **Filled:** Top `[4, 4, 0, 0]` radius, `surfaceContainerHighest`, `1px` bottom `onSurfaceVariant`. **Outlined:** `4dp` radius, `1px outline`. | **Focus:** `2px` `primary` border/indicator + floating `primary` label. **Error:** `error` stroke + helper text. |
| **Expressive Loading Indicator** | Soft morphing organic `star`/`polygon` glyph (`48dp`) inside `primaryContainer` circle — never bare gray spinners. | Animated in Phase 2 only. |

---

## 6. Concrete Do vs. Don't Pairs

| Do (Native Material 3 Expressive) | Don't (Generic / Cross-OS Defect) |
| :--- | :--- |
| Frame compact screens with the canonical **stock Android 17** `Chrome/Android-StatusBar` component (`12:30` bold + exact centered `18 × 18dp` punch-hole + **Cellular → Wi-Fi → solid horizontal pill battery** w/ right nub) + Android gesture bar. | Do NOT use legacy pre-Android 16 vertical battery / cellular triangle / Wi-Fi-first order, hand-redraw inconsistent bars, or leak iOS `9:41`, Dynamic Island pills, double-bezel iOS batteries, or Liquid Glass bars. |
| Use distinct Material Symbols with **clean inner cutouts** (outlined rest, filled active) via `instanceSwap`. | Do NOT draw `Today` as a solid black dot, `Forecast` as a solid black square, or a pin as a blob. |
| Build an **asymmetric expressive Bento layout** (organic `star`/pill/arch tiles, radial gauges, temp curve) on `surfaceContainer` steps. | Do NOT clone an iOS wireframe or wrap 5 white mini-cards inside a gray Hourly Forecast card. |
| Use neutral-6 `#111318` / `#141218` dark surfaces stepping lighter to `#33353A` with vibrant container pairs. | Do NOT use pure `#000000` black as the base dark-mode canvas or slap heavy black drop shadows on cards. |
| Apply **Emphasized** variable weights on hero titles/KPIs paired with crisp **Baseline** `Regular` body text. | Do NOT flatten every heading and hero temperature into the same generic `600` weight across the whole app. |
| Show a **leading `18dp` checkmark (`✓`)** + `secondaryContainer` fill on selected **Filter Chips**, give chips `>= 48dp` touch height, and align hourly sparkline points to each column label's exact center X. | Do NOT omit the selected checkmark on Filter Chips, ship `32dp` unpadded touch targets, let curve endpoints drift off-column, or crowd metric copy `< 12px` from decorative badge shapes. |
| Set explicit `rowTracks` (or `height >= row1 + rowGap + row2`) on `layout: "grid"` Bento containers, place a matching foreground icon inside every `star`/clover list badge (consistent corner radius), and label both ends (`Light` · `Heavy`) of radar legend pills. | Do NOT leave `rowTracks: []` when Row 1 tiles exceed half height (crushing Row 2's gap below `12dp`), render empty pastel `star` blobs in city lists, or omit `"Heavy"` from precipitation legends. |
| Adapt compact bottom Navigation Bars into a `80dp` Navigation Rail or Drawer on `>= 600dp` tablets, keeping `>= 8dp` gaps between `48 x 48dp` targets. | Do NOT ship a stretched phone bottom bar on tablets, copy Cupertino switches/modals, or let controls hide under system/IME insets. |
| Cap Top App Bar actions to `2–3` icons (+ overflow menu), place Snackbars above Navigation Bar / below FAB (with `Undo` for reversible actions), and order Dialog buttons Dismiss-left / Confirm-right. | Do NOT crowd 5+ icons into a Top App Bar, overlap Snackbars with the FAB/Navigation Bar, or swap dialog confirm/dismiss button order. |
