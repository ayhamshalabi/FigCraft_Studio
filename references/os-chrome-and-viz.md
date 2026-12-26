# Verified FigCraft 0.21.0 OS Chrome & Micro-Visualization Recipes

> **On-Demand Reference:** Load **only** when constructing new screens or explorations that need pixel-accurate native OS chrome, `instanceSwap` navigation items, or micro-visualizations. Every key below is verified against native `storytold/figcraft` (`v0.21.0`).

---

## 0. Variable Binding & Light/Dark Mode Syntax (Verified FigCraft `0.21.0`)

> **Placeholder Rule:** All color placeholders and illustrative hex values in **Sections 0–3** show syntax and visual structure **only** — **never** treat them as a default project palette. Derive every palette fresh from the user's product, brand, or active design language, and whenever a `"Color"` variable collection exists on `00 - Design System`, replace every literal fill, stroke, and text hex with `{$var: "<token>"}` or follow up with `variable.bind`.

**Verified FigCraft `0.21.0` Binding Traps (Canonical Reference):**
- **Dual-mode `"Color"` collection (`variable.createCollection`, `variable.addMode`, `variable.create`):** Always pass explicit **both** modes (`values: {"Light": ..., "Dark": ...}`) using exact Title Case **case-sensitive** mode names `["Light", "Dark"]` — omitting `"Dark"` silently fills Dark with solid `#000000`, and passing a single `value` silently copies Light into Dark. Include `ink/onAccent` and derived alpha/mix tokens (`{alpha: {variable: "bg/canvas", opacity: 0}}` / `{mix: {from, to, t}}`). Verify `>= 4.5:1` contrast for every `ink/*` and accent text token (including `ink/muted`) against `bg/canvas`, `bg/surface`, and `bg/subtle` in **both** modes.
- **Arrays & gradient stops:** `fills: [...]` / `strokes: [...]` arrays and gradient `stops` reject `{$var: ...}` (`fills must be paints or colours`). Create gradients/multi-paints with placeholder stops, then immediately run `variable.bind {ids: [<id>], field: "fills/0/stops/<i>/color" | "fills/<i>/color" | "strokes/<i>/color" | "effects/<i>/color", variable: "<token>"}`.
- **`icons.insert` child `VECTOR` trap:** `icons.insert` accepts only hex `color` and inserts a wrapper `FRAME` containing child `VECTOR` layer(s). Immediately run `variable.bind {ids: [<vector_id>], field: "fill", variable: "<token>"}` (or `"stroke"`) on every child `VECTOR` — never only on the wrapper frame.

```json
// 1. Canonical collection & dual-mode variables (ALWAYS pass BOTH "Light" and "Dark" — exact Title Case!)
// Omitting "Dark" in `values` silently defaults Dark to #000000; single `value` silently copies Light into Dark.
{ "command": "variable.createCollection", "params": { "name": "Color", "modes": ["Light", "Dark"] } },
// Replace <*_hex> placeholders with colors chosen specifically for THIS project (do not reuse a canned palette).
{ "command": "variable.create", "params": { "collection": "Color", "name": "bg/canvas", "type": "color", "values": { "Light": "<bg_canvas_light_hex>", "Dark": "<bg_canvas_dark_hex>" } } },
{ "command": "variable.create", "params": { "collection": "Color", "name": "ink/primary", "type": "color", "values": { "Light": "<ink_primary_light_hex>", "Dark": "<ink_primary_dark_hex>" } } },
{ "command": "variable.create", "params": { "collection": "Color", "name": "ink/onAccent", "type": "color", "values": { "Light": "<ink_onAccent_light_hex>", "Dark": "<ink_onAccent_dark_hex>" } } },
// Derived alpha variable for mode-aware gradient fade scrims & translucent tints
{ "command": "variable.create", "params": { "collection": "Color", "name": "bg/canvas-0", "type": "color", "values": { "Light": { "alpha": { "variable": "bg/canvas", "opacity": 0 } }, "Dark": { "alpha": { "variable": "bg/canvas", "opacity": 0 } } } } },

// 2. Inline $var works directly on `fill`, `stroke`, and `page.setBackground` (frames, shapes, text, vectors)
{ "command": "page.setBackground", "params": { "id": "<page_id>", "color": { "$var": "bg/canvas" } } },
{ "as": "card", "command": "node.create", "params": { "type": "frame", "name": "Card/Metric", "props": { "fill": { "$var": "bg/surface" }, "stroke": { "$var": "border/hairline" }, "strokeWeight": 1 }, "children": [
  { "type": "text", "name": "Label", "text": "Ready", "props": { "fill": { "$var": "ink/primary" }, "fontSize": 16 } }
] } },

// 3. `fills: [...]` / `strokes: [...]` arrays and gradient `stops` REJECT `$var` — bind right after creation!
{ "as": "scrim", "command": "node.create", "params": { "type": "rectangle", "name": "Nav/FadeScrim", "width": 402, "height": 112, "props": { "fills": [{ "type": "linearGradient", "from": [0.5, 0], "to": [0.5, 1], "stops": [{ "position": 0, "color": "<placeholder_transparent_hex>" }, { "position": 1, "color": "<placeholder_solid_hex>" }] }] } } },
{ "command": "variable.bind", "params": { "ids": [{ "$ref": "scrim" }], "field": "fills/0/stops/0/color", "variable": "bg/canvas-0" } },
{ "command": "variable.bind", "params": { "ids": [{ "$ref": "scrim" }], "field": "fills/0/stops/1/color", "variable": "bg/canvas" } },

// 4. Paint styles & icon vectors (`icons.insert` takes hex only — bind its child VECTOR id, not the wrapper frame!)
{ "command": "style.bind", "params": { "style": "Surface/Default", "field": "fill", "variable": "bg/surface" } },
{ "command": "variable.bind", "params": { "ids": ["<icon_vector_child_id>"], "field": "fill", "variable": "ink/primary" } },

// 5. Dual-mode verification gate (`token.hardcoded-color` is severity `low` — pass failOn: "low"!)
{ "command": "design.assert", "params": { "ids": ["<screen_ids>"], "rules": ["token.hardcoded-color"], "failOn": "low" } },
{ "command": "design.assert", "params": { "ids": ["<screen_ids>"], "rules": ["color.contrast"], "modes": { "Color": "Light" }, "failOn": "high" } },
{ "command": "design.assert", "params": { "ids": ["<screen_ids>"], "rules": ["color.contrast"], "modes": { "Color": "Dark" }, "failOn": "high" } },
{ "command": "variable.setMode", "params": { "ids": ["<page_or_screen_ids>"], "collection": "Color", "mode": "Dark" } }
```

---

## 1. Icon Source Order (Zero 1-Primitive Fake Icons)

1. **Check installed FigCraft icon packs first:** Call `icons.libraries {}`.
   - If `phosphor` or `bootstrap` is already downloaded inside FigCraft desktop, search via `icons.search {query: "sun", library: "phosphor", variant: "regular"}` and insert with `icons.insert {library: "phosphor", name: "sun", variant: "regular", size: 20, color: "#FFFFFF"}`.
   - **Required binding step:** `icons.insert` returns a wrapper `FRAME` containing child `VECTOR` layer(s) with hardcoded hex fill/stroke — inspect `{id, depth: 2}` and bind every child `VECTOR` via `variable.bind {ids: [<vector_id>], field: "fill", variable: "<token>"}` (or `"stroke"`).
2. **Bundled offline plugin icon packs (`assets/icons/` — zero user download needed):**
   - Ships **4 free, MIT/ISC packs offline** (`manifest.json` + `.tar.gz` archives + `.tsv` tag indexes; **never** Wensity or Hugeicons Pro):
     - `phosphor` (`regular`, `thin`, `light`, `bold`, `fill`, `duotone` — fill-based; 1,512 icons / 9,072 SVGs)
     - `tabler` (`outline`, `filled` — stroke for `outline`, fill for `filled`; 5,750 icons / 7,129 SVGs)
     - `lucide` (`outline` — stroke-based; 2,537 SVGs)
     - `hugeicons-free` (`stroke-rounded` — stroke-based free tier only; 6,038 SVGs)
   - **Recommended OS pairings:** Apple HIG → `phosphor` (`light`/`regular`/`fill`) or `lucide`; Material 3 → `phosphor` (`regular`/`fill`/`duotone`) or `tabler` (`outline`/`filled`); Fluent 2 → `tabler` (`outline`/`filled`) or `phosphor`; One UI → `hugeicons-free` (`stroke-rounded`) or `phosphor`.
   - **Search & extract (cross-platform, zero Python/Node needed):**
     - Windows (PowerShell): `scripts/get-icon.ps1 search -Query "sun" -Pack phosphor -Limit 10`, single `scripts/get-icon.ps1 get -Pack phosphor -Name sun -Variant duotone -Size 20 -Color "#FFFFFF"`, or fast **1-pass batch** `scripts/get-icon.ps1 batch -Spec '[{"pack":"lucide","name":"search"},{"pack":"tabler","name":"settings","variant":"filled"}]'`.
     - macOS / Linux (bash): `scripts/get-icon.sh search --query "sun" --pack phosphor --limit 10`, `scripts/get-icon.sh get --pack phosphor --name sun --variant duotone --size 20 --color "#FFFFFF"`, or `scripts/get-icon.sh batch --spec "lucide:outline:search,tabler:filled:settings"`.
   - **Insert & bind:** Pass each extracted SVG into `vector.generate {svg: "<svg ...>...</svg>", size: 20, parent: <frame_id>}`. Immediately inspect `{id, depth: 2}` and run `variable.bind` on every child `VECTOR` (`field: "fill"` for fill-based packs/variants like Phosphor and Tabler `filled`; `field: "stroke"` for stroke-based packs/variants like Lucide, Tabler `outline`, and Hugeicons Free — keeping Phosphor `duotone`'s `0.2` layer opacity intact). Never leave literal `-Color` hex unbound (`token.hardcoded-color` must stay `0`).
3. **Hand-authored fallback (multi-path SVG):** Only when no icon matches across the installed or bundled packs, author a clean multi-path SVG via `vector.generate {svg: "<svg viewBox=\"0 0 24 24\" ...>...</svg>", size: 20, parent: <frame_id>}` or `node.create {type: "vector", path: "...", width: 20, height: 20}`.
4. **Never** draw a Sun as a single circle, a Calendar as a solid rectangle, a Radar map as two flat ovals, or collapse an active filled icon into a solid square with no interior cutouts; match the platform's stroke/fill grammar.
5. **Spot Illustrations ≠ UI Icons:** For Empty States, Onboarding, or Hero spot illustrations (`480×360` 4:3 SVGs), load [`references/illustration-styles.md`](illustration-styles.md) (`assets/illustration-styles/*.json` — 14 styles + `isometric-v2`). Always treat upstream seed colors as role references only and bind child `VECTOR` layers to `"Color"` variables on production builds.

---

## 2. Native OS Chrome Snippets

### A. Apple iOS 27 — Canonical Status Bar (`402 × 54 pt`, `62 pt` safe area), Home Indicator, & Minimal Weather Toolbar

> **Instantiate, Never Redraw:** Create `Chrome/iOS-StatusBar` **once as a reusable component on `00 - Design System`** and instantiate it at `(x: 0, y: 0)` on every iPhone screen (iPhone 17 / 17 Pro / 18 Pro `402 × 874 pt` class; `62 pt` top safe area). Do **not** use `mainAlign: "spaceBetween"` around the Dynamic Island (left clock width ≠ right cluster width pushes the island off-center). Physical cutout uses `#000000` (optionally bind to an intentional `"hardware/cutout"` token with `{"Light": "#000000", "Dark": "#000000"}` to keep `token.hardcoded-color` at strict `0`). Define `"ink/batteryBorder"` as derived `{ "alpha": { "variable": "ink/primary", "opacity": 0.4 } }`. On dark/photo backdrops (e.g., Weather sky), apply `variable.setMode` `"Dark"` to the status bar instance so `ink/primary` switches to `#FFFFFF`.

```json
// Canonical iOS 27 Status Bar component (verified FigCraft 0.21.0 — render-checked at 3x!)
// Frame: 402 x 54 pt (leave 62 pt screen top safe-area inset so content clears the Dynamic Island).
// iOS 27 refinements: slightly bolder/rounder pill-capped bars, softer 3-band Wi-Fi, continuous rounded capsule battery.
{
  "type": "component", "name": "Chrome/iOS-StatusBar", "x": 0, "y": 0, "width": 402, "height": 54,
  "props": { "fill": "none" },
  "children": [
    {
      "type": "text", "name": "Time", "text": "9:41", "x": 0, "y": 18.5, "width": 138.5, "height": 22,
      "props": {
        "fontFamily": "Inter", "fontWeight": 600, "fontSize": 17, "lineHeight": 22, "letterSpacing": -0.4,
        "textAlign": "center", "textAlignVertical": "middle", "textAutoResize": "none",
        "fill": { "$var": "ink/primary" }, "features": { "tnum": true }
      }
    },
    {
      "type": "rectangle", "name": "DynamicIsland", "x": 138.5, "y": 11, "width": 125, "height": 37,
      "props": { "fill": "#000000", "cornerRadius": 9999 }
    },
    {
      "type": "frame", "name": "SystemCluster", "x": 263.5, "y": 11, "width": 138.5, "height": 37,
      "props": { "fill": "none", "layout": "horizontal", "mainAlign": "center", "crossAlign": "center", "gap": 7 },
      "children": [
        {
          "type": "frame", "name": "Icon/Cellular", "width": 19.6, "height": 12.5, "props": { "fill": "none" },
          "children": [
            { "type": "rectangle", "name": "Bar1", "x": 0.0,  "y": 7.7, "width": 3.4, "height": 4.8,  "props": { "fill": { "$var": "ink/primary" }, "cornerRadius": 1.5 } },
            { "type": "rectangle", "name": "Bar2", "x": 5.4,  "y": 5.3, "width": 3.4, "height": 7.2,  "props": { "fill": { "$var": "ink/primary" }, "cornerRadius": 1.5 } },
            { "type": "rectangle", "name": "Bar3", "x": 10.8, "y": 2.7, "width": 3.4, "height": 9.8,  "props": { "fill": { "$var": "ink/primary" }, "cornerRadius": 1.5 } },
            { "type": "rectangle", "name": "Bar4", "x": 16.2, "y": 0.0, "width": 3.4, "height": 12.5, "props": { "fill": { "$var": "ink/primary" }, "cornerRadius": 1.5 } }
          ]
        },
        {
          "type": "vector", "name": "Icon/WiFi", "width": 17.5, "height": 12.5, "closed": true,
          "path": "M 0.55 3.70 A 11.60 11.60 0 0 1 16.95 3.70 A 1.20 1.20 0 0 1 15.26 5.39 A 9.20 9.20 0 0 0 2.24 5.39 A 1.20 1.20 0 0 1 0.55 3.70 Z M 3.41 6.56 A 7.55 7.55 0 0 1 14.09 6.56 A 1.20 1.20 0 0 1 12.39 8.26 A 5.15 5.15 0 0 0 5.11 8.26 A 1.20 1.20 0 0 1 3.41 6.56 Z M 6.56 9.71 A 3.10 3.10 0 0 1 10.94 9.71 L 9.35 11.55 Q 8.75 12.25 8.15 11.55 Z",
          "props": { "fill": { "$var": "ink/primary" } }
        },
        {
          "type": "frame", "name": "Icon/Battery", "width": 28.5, "height": 13.5, "props": { "fill": "none" },
          "children": [
            { "type": "rectangle", "name": "BatteryBody", "x": 0,  "y": 0,   "width": 26,  "height": 13.5, "props": { "fill": "none", "stroke": { "$var": "ink/batteryBorder" }, "strokeWeight": 1, "strokeAlign": "inside", "cornerRadius": 4.6 } },
            { "type": "rectangle", "name": "BatteryFill", "x": 2,  "y": 2,   "width": 22,  "height": 9.5,  "props": { "fill": { "$var": "ink/primary" }, "cornerRadius": 2.8 } },
            { "type": "rectangle", "name": "BatteryCap",  "x": 27, "y": 4.5, "width": 1.5, "height": 4.5,  "props": { "fill": { "$var": "ink/batteryBorder" }, "cornerRadius": [0, 1.5, 1.5, 0] } }
          ]
        }
      ]
    }
  ]
}
// Home Indicator (place at bottom of 874pt screen, y: 861; or y: 839 on 852pt)
{ "type": "rectangle", "name": "Chrome/iOS-HomeIndicator", "x": 134, "y": 861, "width": 134, "height": 5, "props": { "fill": "#FFFFFFCC", "cornerRadius": 9999 } }
// Apple Weather Minimal Bottom Toolbar (Map left · Page Dots center · List right — NO 4-tab bar)
{
  "type": "frame", "name": "Chrome/iOS-WeatherToolbar", "width": 402, "height": 49,
  "props": { "fill": "#12345466", "layout": "horizontal", "mainAlign": "spaceBetween", "crossAlign": "center", "padding": [0, 20, 0, 20], "strokes": [{"type": "solid", "color": "#FFFFFF24"}], "strokeSides": [1, 0, 0, 0], "strokeWeight": 0.75 }
}
```
*(Apply `effect.add {ids: [<toolbar_id>], type: "backgroundBlur", effect: {radius: 24}}` or `type: "glass"` on floating Liquid Glass capsules. Use `SF Pro Text` when installed; `Inter` is the bundled OFL fallback.)*

### B. Stock Android 17 (Pixel / Material 3 Expressive) — Canonical Status Bar (`412 × 36 dp`) & Gesture Bar

> **One Canonical Android Device Bar:** Reuse this exact **stock Android 17** (Material 3 Expressive, introduced in Android 16 QPR1) status bar across **all** Android mobile guides (Material 3 and One UI). Since Android 16 QPR1 / 17, the right cluster order is **Cellular → Wi-Fi → Solid Horizontal Pill Battery** with a bolder `600` clock (`Roboto` `14.5sp`). Create `Chrome/Android-StatusBar` **once as a reusable component on `00 - Design System`** and instantiate it at `(x: 0, y: 0)` on every Android screen. Do **not** use `mainAlign: "spaceBetween"` around the punch-hole cutout. Optional dynamic battery states: charging `#34A853` green (+ bolt), Battery Saver `#FBBC04` yellow (+ `+`), low `#EA4335` red; optional bold `%` inside; for partial charge without `%`, set `BatteryBody` fill to `ink/batteryBorder` and place a left-anchored `ink/primary` `BatteryFill` rectangle inside it.

```json
// Canonical Stock Android 17 (M3E) Status Bar component (verified FigCraft 0.21.0 — render-checked at 3x!)
// Frame: 412 x 36 dp (18x18 center punch-hole at x=197, y=9; non-9:41 bold clock; order: Cellular -> Wi-Fi -> Horizontal Battery).
{
  "type": "component", "name": "Chrome/Android-StatusBar", "x": 0, "y": 0, "width": 412, "height": 36,
  "props": { "fill": "none" },
  "children": [
    {
      "type": "text", "name": "Clock", "text": "12:30", "x": 20, "y": 8, "width": 56, "height": 20,
      "props": {
        "fontFamily": "Roboto", "fontWeight": 600, "fontSize": 14.5, "lineHeight": 20,
        "textAlign": "left", "textAlignVertical": "middle", "textAutoResize": "none",
        "fill": { "$var": "ink/primary" }, "features": { "tnum": true }
      }
    },
    {
      "type": "ellipse", "name": "CameraCutout", "x": 197, "y": 9, "width": 18, "height": 18,
      "props": { "fill": "#000000" }
    },
    {
      "type": "frame", "name": "AndroidStatusIcons", "x": 228, "y": 8, "width": 164, "height": 20,
      "props": { "fill": "none", "layout": "horizontal", "mainAlign": "max", "crossAlign": "center", "gap": 6 },
      "children": [
        {
          "type": "frame", "name": "Icon/Cellular", "width": 16.9, "height": 11.5, "props": { "fill": "none" },
          "children": [
            { "type": "rectangle", "name": "Bar1", "x": 0.0,  "y": 7.5, "width": 3.1, "height": 4.0,  "props": { "fill": { "$var": "ink/primary" }, "cornerRadius": 0.9 } },
            { "type": "rectangle", "name": "Bar2", "x": 4.6,  "y": 5.0, "width": 3.1, "height": 6.5,  "props": { "fill": { "$var": "ink/primary" }, "cornerRadius": 0.9 } },
            { "type": "rectangle", "name": "Bar3", "x": 9.2,  "y": 2.5, "width": 3.1, "height": 9.0,  "props": { "fill": { "$var": "ink/primary" }, "cornerRadius": 0.9 } },
            { "type": "rectangle", "name": "Bar4", "x": 13.8, "y": 0.0, "width": 3.1, "height": 11.5, "props": { "fill": { "$var": "ink/primary" }, "cornerRadius": 0.9 } }
          ]
        },
        {
          "type": "vector", "name": "Icon/WiFi", "width": 16, "height": 11.5, "closed": true,
          "path": "M 0.29 3.35 A 11.00 11.00 0 0 1 15.71 3.35 L 13.96 5.14 A 8.50 8.50 0 0 0 2.04 5.14 Z M 3.09 6.21 A 7.00 7.00 0 0 1 12.91 6.21 L 11.22 7.92 A 4.60 4.60 0 0 0 4.78 7.92 Z M 5.76 8.92 A 3.20 3.20 0 0 1 10.24 8.92 L 8.35 10.95 Q 8.00 11.40 7.65 10.95 Z",
          "props": { "fill": { "$var": "ink/primary" } }
        },
        {
          "type": "frame", "name": "Icon/Battery", "width": 24.5, "height": 12, "props": { "fill": "none" },
          "children": [
            { "type": "rectangle", "name": "BatteryBody", "x": 0,    "y": 0,    "width": 22,  "height": 12,  "props": { "fill": { "$var": "ink/primary" }, "cornerRadius": 3.6 } },
            { "type": "rectangle", "name": "BatteryCap",  "x": 22.9, "y": 3.75, "width": 1.6, "height": 4.5, "props": { "fill": { "$var": "ink/batteryBorder" }, "cornerRadius": [0, 1.2, 1.2, 0] } }
          ]
        }
      ]
    }
  ]
}
// Bottom Gesture Bar (center at bottom of 915px screen, y: 903)
{ "type": "rectangle", "name": "Chrome/Android-GestureBar", "x": 152, "y": 903, "width": 108, "height": 4, "props": { "fill": "#191C2099", "cornerRadius": 9999 } }
```

### C. Windows 11 (Fluent 2 / WinUI 3) — `AppWindowTitleBar` (`1280 x 48`) & `NavigationView` Item
```json
// Integrated Win11 Title Bar (48px tall with AutoSuggestBox + right-aligned 46x32 caption buttons)
{
  "type": "frame", "name": "Chrome/Win11-TitleBar", "width": 1280, "height": 48,
  "props": { "fill": "none", "layout": "horizontal", "mainAlign": "spaceBetween", "crossAlign": "center", "padding": [0, 0, 0, 12] },
  "children": [
    { "type": "frame", "name": "TitleLeft", "props": { "fill": "none", "layout": "horizontal", "gap": 10, "crossAlign": "center" } /* Hamburger 40x32 + AppIcon 16x16 + Caption 12px title */ },
    { "type": "frame", "name": "AutoSuggestBox", "width": 360, "height": 32, "props": { "fill": "#FFFFFF", "cornerRadius": 4, "strokes": [{"type": "solid", "color": "#00000024"}], "strokeSides": [1, 1, 1.5, 1], "layout": "horizontal", "mainAlign": "spaceBetween", "crossAlign": "center", "padding": [0, 10, 0, 12] } },
    { "type": "frame", "name": "CaptionControls", "props": { "fill": "none", "layout": "horizontal", "gap": 0 }, "children": [
      { "type": "frame", "name": "Btn/Minimize", "width": 46, "height": 32, "props": { "fill": "none", "layout": "horizontal", "mainAlign": "center", "crossAlign": "center" } },
      { "type": "frame", "name": "Btn/Maximize", "width": 46, "height": 32, "props": { "fill": "none", "layout": "horizontal", "mainAlign": "center", "crossAlign": "center" } },
      { "type": "frame", "name": "Btn/Close", "width": 46, "height": 32, "props": { "fill": "none", "layout": "horizontal", "mainAlign": "center", "crossAlign": "center" } }
    ] }
  ]
}
// NavigationView Item component — bind Icon slot via component.addProperty {id, name: "Icon", type: "instanceSwap", layer: <icon_slot_id>}
{
  "type": "component", "name": "WinUI/NavItem", "width": 224, "height": 38,
  "props": { "fill": "#0000000A", "cornerRadius": 4, "layout": "horizontal", "crossAlign": "center", "gap": 12, "padding": [0, 12, 0, 0] },
  "children": [
    { "type": "rectangle", "name": "ActiveIndicator", "width": 3, "height": 16, "props": { "fill": "#0F6CBD", "cornerRadius": 9999 } },
    { "type": "frame", "name": "IconSlot", "width": 18, "height": 18, "props": { "fill": "none" } },
    { "type": "text", "name": "Label", "text": "Today", "props": { "fontFamily": "Segoe UI Variable", "fontWeight": 600, "fontSize": 14, "fill": "#242424" } }
  ]
}
```

---

## 3. Domain Micro-Visualization Snippets

> **Domain Micro-Visualizations Required:** Replace plain text-only metric boxes with native FigCraft visual widgets where appropriate — multi-stop `linearGradient` temperature/range bars, `ellipse` `arcStart`/`arcSweep`/`arcInner` gauges & compass rings, smooth `vector` sparklines/horizon curves, and layered map grid/contour paths.

### A. Multi-Stop Temperature / AQI Range Bar
```json
// Track (120 x 5px pill) with positioned inner gradient fill pill
{
  "type": "frame", "name": "Viz/TempRangeTrack", "width": 120, "height": 5,
  "props": { "fill": "#FFFFFF29", "cornerRadius": 9999, "clip": true },
  "children": [
    { "type": "rectangle", "name": "RangeFill", "x": 18, "y": 0, "width": 72, "height": 5, "props": {
      "cornerRadius": 9999,
      "fills": [{ "type": "linearGradient", "from": [0, 0.5], "to": [1, 0.5], "stops": [
        { "position": 0.0, "color": "#5AC8FA" },
        { "position": 0.55, "color": "#FFD60A" },
        { "position": 1.0, "color": "#FF9500" }
      ] }]
    } }
  ]
}
```

### B. Radial Arc Gauge (`arcStart` / `arcSweep` / `arcInner` — UV, Humidity, Compass)
```json
// Background 240° track + active arc overlay inside a 96x96 frame
{ "type": "ellipse", "name": "GaugeTrack", "x": 0, "y": 0, "width": 96, "height": 96, "props": { "arcStart": 150, "arcSweep": 240, "arcInner": 0.82, "fill": "#FFFFFF2E" } }
{ "type": "ellipse", "name": "GaugeValue", "x": 0, "y": 0, "width": 96, "height": 96, "props": { "arcStart": 150, "arcSweep": 115, "arcInner": 0.82, "fill": "#FFD60A" } }
```

### C. Smooth Hourly Sparkline Curve (`vector` SVG `path`)
```json
// Smooth cubic Bezier curve across 6 hourly points (replace flat text-only hourly rows where appropriate)
{
  "type": "vector", "name": "Viz/HourlyTempCurve", "width": 320, "height": 56,
  "path": "M 0 38 C 32 34, 48 24, 64 24 C 96 24, 112 10, 128 10 C 160 10, 176 8, 192 8 C 224 8, 240 20, 256 20 C 288 20, 304 34, 320 36",
  "closed": false,
  "props": { "fill": "none", "stroke": "#FFD60A", "strokeWeight": 2.5, "strokeCap": "round", "strokeJoin": "round" }
}
```

### D. Layered Radar / Map Surface (Never 2 Solid Ovals!)
Combine at least **4 visual layers** inside a clipped map frame (`clip: true`, `cornerRadius: 12–16`):
1. Subtle land/water vector coastline polygon (`vector`) + soft `0.5px` lat/lon gridlines (`10–14%` opacity).
2. Soft feathered precipitation band (`radialGradient` or multi-stop translucent contour `vector` paths at `20%` -> `45%` -> `70%` opacity + `layerBlur` `radius: 12`).
3. Crisp user location marker: outer translucent halo (`24px`, `25%` accent) + white ring (`12px`, `2px` white stroke) + accent center dot (`8px`).
4. Floating map legend pill (`Light` [gradient bar] `Heavy` — include **both** endpoints!) + timestamp/timeline chip (`12:30 PM`, `backgroundBlur`; give inner track `sizingH: "fill"` so `sum(labels + gaps + padding) <= pill.width`).

### E. Preventing Card Text Clipping (`text.fit`)
After populating compact metric cards (e.g., `"4 Moderate"`, `"19 km/h"`), set `sizingH: "fill"` / `textAutoResize: "height"` (or fixed width) and run `text.fit {ids: [<metric_value_ids>], maxLines: 1, minSize: 18, orphans: true}` whenever values might exceed container width.
