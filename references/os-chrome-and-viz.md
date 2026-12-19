# Verified FigCraft 0.21.0 OS Chrome & Micro-Visualization Recipes

> **On-Demand Reference:** Load **only** when constructing new screens or explorations that need pixel-accurate native OS chrome, `instanceSwap` navigation items, or micro-visualizations. Every key below is verified against native `storytold/figcraft` (`v0.21.0`).

---

## 0. Variable Binding & Light/Dark Mode Syntax (Verified FigCraft `0.21.0`)

> **Placeholder Rule:** Hex values inside the structural recipes in Sections 1–3 below illustrate visual intent **only**. Whenever a `Color` variable collection exists on `00 - Design System`, replace every literal fill, stroke, and text hex with `{$var: "<token>"}` or follow up with `variable.bind`.

```json
// 1. Canonical collection & dual-mode variables (ALWAYS pass BOTH "Light" and "Dark" — exact Title Case!)
// Omitting "Dark" in `values` silently defaults Dark to #000000; single `value` silently copies Light into Dark.
{ "command": "variable.createCollection", "params": { "name": "Color", "modes": ["Light", "Dark"] } },
{ "command": "variable.create", "params": { "collection": "Color", "name": "bg/canvas", "type": "color", "values": { "Light": "#F5F1EA", "Dark": "#161311" } } },
{ "command": "variable.create", "params": { "collection": "Color", "name": "ink/primary", "type": "color", "values": { "Light": "#231F1B", "Dark": "#F5F0E8" } } },
{ "command": "variable.create", "params": { "collection": "Color", "name": "ink/onAccent", "type": "color", "values": { "Light": "#FFFDFA", "Dark": "#161311" } } },
// Derived alpha variable for mode-aware gradient fade scrims & translucent tints
{ "command": "variable.create", "params": { "collection": "Color", "name": "bg/canvas-0", "type": "color", "values": { "Light": { "alpha": { "variable": "bg/canvas", "opacity": 0 } }, "Dark": { "alpha": { "variable": "bg/canvas", "opacity": 0 } } } } },

// 2. Inline $var works directly on `fill`, `stroke`, and `page.setBackground` (frames, shapes, text, vectors)
{ "command": "page.setBackground", "params": { "id": "<page_id>", "color": { "$var": "bg/canvas" } } },
{ "as": "card", "command": "node.create", "params": { "type": "frame", "name": "Card/Metric", "props": { "fill": { "$var": "bg/surface" }, "stroke": { "$var": "border/hairline" }, "strokeWeight": 1 }, "children": [
  { "type": "text", "name": "Label", "text": "Ready", "props": { "fill": { "$var": "ink/primary" }, "fontSize": 16 } }
] } },

// 3. `fills: [...]` / `strokes: [...]` arrays and gradient `stops` REJECT `$var` — bind right after creation!
{ "as": "scrim", "command": "node.create", "params": { "type": "rectangle", "name": "Nav/FadeScrim", "width": 402, "height": 112, "props": { "fills": [{ "type": "linearGradient", "from": [0.5, 0], "to": [0.5, 1], "stops": [{ "position": 0, "color": "#F5F1EA00" }, { "position": 1, "color": "#F5F1EA" }] }] } } },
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
   - If `phosphor` or `bootstrap` is installed, search via `icons.search {query: "sun", library: "phosphor", variant: "regular"}` and insert with `icons.insert {library: "phosphor", name: "sun", variant: "regular", size: 20, color: "#FFFFFF"}`.
   - **Required binding step:** `icons.insert` returns a wrapper `FRAME` containing child `VECTOR` layer(s) with hardcoded hex fill/stroke — inspect `{id, depth: 2}` and bind every child `VECTOR` via `variable.bind {ids: [<vector_id>], field: "fill", variable: "<token>"}` (or `"stroke"`).
2. **Offline fallback (multi-path SVG):** Use `vector.generate {svg: "<svg viewBox=\"0 0 24 24\" ...>...</svg>", size: 20, parent: <frame_id>}` or `node.create {type: "vector", path: "...", width: 20, height: 20}`.
3. **Never** represent icons as a single circle/rectangle or collapse an active filled icon into a solid square with no interior cutouts.

---

## 2. Native OS Chrome Snippets

### A. Apple iOS — Status Bar (`393 x 59`), Home Indicator (`393 x 34`), & Minimal Weather Toolbar
```json
// Status bar frame (place at y: 0, width: 393, height: 59)
{
  "type": "frame", "name": "Chrome/iOS-StatusBar", "width": 393, "height": 59,
  "props": { "fill": "none", "layout": "horizontal", "mainAlign": "spaceBetween", "crossAlign": "center", "padding": [12, 24, 10, 28] },
  "children": [
    { "type": "text", "name": "Time", "text": "9:41", "props": { "fontFamily": "Inter", "fontWeight": 600, "fontSize": 16, "fill": "#FFFFFF", "features": {"tnum": true} } },
    { "type": "rectangle", "name": "DynamicIsland", "width": 126, "height": 37, "props": { "fill": "#000000", "cornerRadius": 9999 } },
    { "type": "frame", "name": "SystemCluster", "props": { "fill": "none", "layout": "horizontal", "gap": 6, "crossAlign": "center" }, "children": [
      /* 4 stepped signal bars + Wi-Fi SVG vector + horizontal rounded battery frame (25x12, cornerRadius: 3.5, inner fill) */
    ] }
  ]
}
// Home Indicator (place at bottom of 852pt screen, y: 839)
{ "type": "rectangle", "name": "Chrome/iOS-HomeIndicator", "x": 129.5, "y": 839, "width": 134, "height": 5, "props": { "fill": "#FFFFFFCC", "cornerRadius": 9999 } }
// Apple Weather Minimal Bottom Toolbar (Map left · Page Dots center · List right — NO 4-tab bar)
{
  "type": "frame", "name": "Chrome/iOS-WeatherToolbar", "width": 393, "height": 49,
  "props": { "fill": "#12345466", "layout": "horizontal", "mainAlign": "spaceBetween", "crossAlign": "center", "padding": [0, 20, 0, 20], "strokes": [{"type": "solid", "color": "#FFFFFF24"}], "strokeSides": [1, 0, 0, 0], "strokeWeight": 0.75 }
}
```
*(Apply `effect.add {ids: [<toolbar_id>], type: "backgroundBlur", effect: {radius: 24}}` or `type: "glass"` on floating Liquid Glass capsules.)*

### B. Android (Material 3 / Samsung One UI) — Punch-Hole Status Bar (`412 x 36`) & Gesture Bar
```json
// Status bar (non-9:41 time, circular center punch-hole camera, Android solid cellular wedge/Wi-Fi/battery — never iOS stepped rounded bars!)
{
  "type": "frame", "name": "Chrome/Android-StatusBar", "width": 412, "height": 36,
  "props": { "fill": "none", "layout": "horizontal", "mainAlign": "spaceBetween", "crossAlign": "center", "padding": [6, 20, 6, 20] },
  "children": [
    { "type": "text", "name": "Clock", "text": "12:30", "props": { "fontFamily": "Roboto", "fontWeight": 500, "fontSize": 14, "fill": "#191C20", "features": {"tnum": true} } },
    { "type": "ellipse", "name": "CameraCutout", "width": 20, "height": 20, "props": { "fill": "#000000" } },
    { "type": "frame", "name": "AndroidStatusIcons", "props": { "fill": "none", "layout": "horizontal", "gap": 6, "crossAlign": "center" } }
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
