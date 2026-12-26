# Samsung One UI (7 / 8) — Native Platform Guide

> **On-Demand Guide:** Load **only** when the user explicitly requests Samsung One UI, Galaxy mobile, tablet, or Fold styling.  
> **Official Reference:** `developer.samsung.com/one-ui` (Viewing & Interaction Areas, Squircle Geometry, Now Bar, Accessibility Scaling).

---

## 1. Philosophy & Visual Signature

One UI exists to make **tall, large-screen phones effortlessly usable with one hand**. Rather than shrinking web layouts or placing critical actions in unreachable top corners, One UI splits every screen into a calm, glanceable **Viewing Area** at the top and a thumb-reachable **Interaction Area** below — wrapped in friendly **continuous squircle curvature** and high-contrast **AMOLED-efficient grouped blocks**.

- **Viewing vs. Interaction Split:** The upper `35–40%` displays large readable titles, hero context, and status — zero crowded primary buttons. All actionable lists, toggles, search bars, dialogs, and navigation sit comfortably in the lower `60–65%` thumb zone.
- **Friendly Softness Without Mud:** Unmistakable **`26px` rounded grouped section cards** (`cornerSmoothing: 0.8`) sit cleanly over a soft neutral light canvas (`#F6F6F8`) or pure **AMOLED black** dark canvas (`#000000` -> `#17171A` cards). Depth reads from crisp luminance contrast — minimal/no heavy drop shadows.
- **One-Handed Continuity:** Even dialogs, confirmation sheets, and floating pill navigation bars anchor to the **lower third** of the viewport so thumbs never stretch.
- **Fluid Accessibility:** Typography and spacing must expand gracefully up to `200%` text scale without clipping or overlapping sibling controls.

---

## 2. Layout & Navigation Decision Matrix

| App Archetype | Viewport / Grid | Viewing Area & Collapse Math | Navigation & Interaction Zone |
| :--- | :--- | :--- | :--- |
| **Utility / Single-Focus** *(Galaxy Weather, Clock, Calculator)* | `412 x 915` or `360 x 800` (`16–20px` outer card margin) | **Expanded header (`240–280px`):** Centered/generous hero status (large temperature + subtle sky visual, `>= 24dp` margins). | Action icons (`+`, menu, search) drop to the **thumb-transition row** right below the header; stacked `26px` grouped metric cards with `12–16px` gaps. |
| **Multi-Destination Mobile** *(Galaxy Store, Samsung Health, Gallery)* | `412 x 915` | Collapsing `240px` Viewing Header -> transitions on scroll to **`56px` Compact App Bar** (`20px` Semibold title left + trailing actions). | **Floating Pill Bottom Navigation** (`56–64px` tall, `9999px` radius, suspended `16px` above gesture bar, 3–4 items) or classic bottom bar. |
| **Settings / Lists** *(One UI Settings, Device Care)* | `412 x 915` | `240px` centered title (`34px` Regular/Light) -> collapses smoothly to `56px`. | Full-width **`26px` grouped `bgCard` blocks** separated by `12–16px` gaps and `13px` muted section subheaders (`20px` left inset). |
| **Lock Screen / AOD Live Surface** | `412 x 915` | Large expressive clock + glanceable weather/date in upper zone. | **Now Bar** pill (`48–56px` tall, `9999px` radius) centered near bottom edge for live media, timers, scores, or maps. |
| **Galaxy Tablet / Fold Unfolded** | `840 x 1180+` | Compact top title strip per pane. | Dual-pane master/detail (`320–360px` left list rail + fluid `26px`-rounded right detail surface, `16px` gutter). |

- **Android Hardware Chrome (Mandatory — Canonical Stock Android 17):** Reuse the exact **stock Android 17 (Pixel / M3E)** `Chrome/Android-StatusBar` component (`412 × 36dp`) from `references/os-chrome-and-viz.md` §2B — built **once on `00 - Design System`** and instantiated at `(0, 0)` on every screen (`12:30` bold non-`9:41` clock, centered `18 × 18dp` circular punch-hole camera at `x: 197, y: 9`, **Cellular → Wi-Fi → solid horizontal pill battery** w/ right nub). Bottom Android gesture bar (`108 × 4dp`, `9999px` radius, `8–10dp` from bottom).
- **Grid & Hit Targets:** `8px` structural grid (`4px` micro). Minimum `48 x 48px` touch targets.

---

## 3. FigCraft 0.21.0 Material & Geometry Recipes

### A. Signature `26px` One UI Grouped Block (True Squircle Curvature)
```json
{
  "cornerRadius": 26,
  "cornerSmoothing": 0.8,
  "fills": [{"type": "solid", "color": "#FFFFFF"}],
  "padding": [4, 0, 4, 0],
  "layout": "vertical",
  "gap": 0
}
// Dark mode (AMOLED): outer canvas = #000000, card fill = #17171A, internal inset divider = #FFFFFF1A (1px, paddingLeft: 16)
```

### B. Floating Pill Navigation Bar & Now Bar (Soft Translucent Blur)
```json
{
  "height": 60,
  "cornerRadius": 9999,
  "fills": [{"type": "solid", "color": "#FFFFFFE0"}],
  "strokes": [{"type": "solid", "color": "#0000000F"}],
  "strokeWeight": 1,
  "effects": [
    {"type": "backgroundBlur", "radius": 24},
    {"type": "dropShadow", "color": "#00000018", "offset": [0, 6], "radius": 20, "spread": 0}
  ]
}
// Dark mode: fill #252529D9, stroke #FFFFFF17
```

### C. Bottom-Anchored Confirmation Dialog & Squircle Icon Badge
```json
// Dialog anchored in lower third of screen (NEVER centered high in top half!)
{
  "cornerRadius": 28,
  "cornerSmoothing": 0.8,
  "fills": [{"type": "solid", "color": "#FFFFFF"}],
  "padding": [24, 24, 20, 24],
  "effects": [{"type": "dropShadow", "color": "#0000001F", "offset": [0, 12], "radius": 32, "spread": 0}]
}
// App/Widget icon squircle container
{
  "width": 44, "height": 44,
  "cornerRadius": 14,
  "cornerSmoothing": 0.85
}
```
### D. Thick Pill Range / Progress Track & Weather Micro-Viz Recipe
```json
// Signature One UI rounded progress/UV/temp track (6–8px tall, full pill)
{
  "height": 8,
  "cornerRadius": 9999,
  "fills": [{"type": "solid", "color": "#0381FE24"}],
  "layout": "horizontal",
  "crossAlign": "center"
}
// Active range fill: cornerRadius 9999, solid accentPrimary or multi-stop linearGradient (blue -> yellow -> orange).
// Hourly forecast strip: single 26px bgCard container with direct vertical columns — ZERO nested mini-cards!
```
- **Micro-Visualizations & 200% Text Scaling:** Use `ellipse` `arcStart`/`arcSweep`/`arcInner` step/UV gauges with circular end-cap indicators and smooth SVG `vector` curves. Set structural rows to `sizingV: "hug"` + `minHeight: 56` and avoid hard fixed heights on text cards so layouts expand gracefully up to `200%` Galaxy accessibility font scaling without clipping.
- **Icons:** Friendly rounded-cap `2px` line icons — check `icons.libraries` first; otherwise pull offline from bundled `hugeicons-free` (`stroke-rounded`) or `phosphor` via `scripts/get-icon.*` -> `vector.generate {svg}` and bind child `VECTOR`s (zero 1-primitive placeholders).

---

## 4. Typography & Color Systems

- **Primary Font:** `SamsungOne` / `One UI Sans` when installed; metric-compatible bundled OFL fallback **`Roboto`** or **`Noto Sans`**. **Font Rule:** `SamsungOne` / `Roboto` / `Noto Sans` apply strictly to One UI; never default to `Inter` in custom designs.

### Spatial One UI Type Ramp (`features: {"tnum": true}` on counters/metrics)

| Style | Size / Line | Weight | Primary Use |
| :--- | :--- | :--- | :--- |
| `Hero Display` | `56–72 / 64–80` | `300` Light / `400` Regular | Weather temp, Health summary, Clock |
| `Viewing Header Title` | `34 / 42` | `400` Regular (or `300` Light) | Centered/generous upper viewing area title |
| `Collapsed App Bar Title` | `20 / 26` | `600` Semibold | Compact scrolled header (`56px`) |
| `Dialog Title` | `18 / 24` | `600` Semibold | Bottom-anchored dialog heading |
| `List Item Primary` | `17 / 22` | `400` Regular / `500` Medium | Settings & list rows |
| `Body Copy` | `15 / 22` | `400` Regular | Descriptions, summaries, dialog text |
| `Button / Tab Label` | `15 / 20` | `600` Semibold | Pill CTAs, bottom nav/dialog buttons |
| `Section Subheader` | `13 / 18` | `600` Semibold | Muted header `16–20px` left-inset above `26px` cards |
| `List Item Secondary` | `13 / 18` | `400` Regular | Row subtitles & helper status |
| `Caption / Badge` | `12 / 16` | `500` Medium | Timestamps, pill tags, micro-chart labels |

### Light & AMOLED True-Black Color Tokens (`00 - Design System`)

> **Binding Rule:** Create these in the canonical `"Color"` collection with exact modes `["Light", "Dark"]` (always specify **both** modes explicitly, plus `onAccent` and derived `{alpha}` tokens). Bind every fill, stroke, text color, gradient stop, and `icons.insert` child `VECTOR` via `{$var: ...}` / `variable.bind` — never copy raw hex literals onto screens.

| Token | Light Mode | Dark Mode (AMOLED) | Role |
| :--- | :--- | :--- | :--- |
| `bgCanvas` | `#F6F6F8` | `#000000` | Outer screen backdrop (true black saves OLED power) |
| `bgCard` | `#FFFFFF` | `#17171A` | `26px` rounded grouped section containers |
| `bgElevated` | `#FFFFFF` | `#252529` | Bottom dialogs, floating pills, popups |
| `textPrimary` | `#010102` | `#FAFAFA` | Primary ink (`>= 4.5:1`) |
| `textSecondary` | `#636366` | `#9C9CA3` | Subtitles, section headers, inactive icons |
| `textDisabled` | `#A1A1A6` | `#5C5C62` | Disabled labels/controls |
| `dividerHairline` | `#00000014` | `#FFFFFF1A` | `1px` inset hairline inside grouped blocks ONLY |
| `accentPrimary` / `accentSoft` | `#0381FE` / `#0381FE1A` | `#3E91FF` / `#3E91FF29` | Samsung Blue primary & highlight |
| `semanticSuccess` / `Warning` / `Error` | `#1E8E3E` / `#E37400` / `#D93025` | `#5BB974` / `#FDD663` / `#F28B82` | Status tokens |

---

## 5. Component Blueprints & Interactive States

Wire every repeating nav/row/shortcut icon using `component.addProperty {type: "instanceSwap"}` so sibling destinations stay distinct.

| Component | Exact Anatomy & Sizing | Key States |
| :--- | :--- | :--- |
| **Expanding Viewing Header** | Upper `240–280px` open zone, `padding: [36, 24, 24, 24]`, centered `34px` title + 1-line subtitle. Collapses smoothly into `56px` left-aligned bar. | **Expanded:** Clean viewing-only space. **Collapsed:** Translucent/canvas bar with crisp `20px Semibold` title. |
| **Action Bar (Thumb Transition)** | `48–52px` row directly beneath Viewing Header, `padding: [0, 16]`, right-aligned `48 x 48px` icon buttons (Search, Add, More `⋮`). | **Pressed:** Circular soft `#00000012` / `#FFFFFF1A` ripple highlight. |
| **Grouped Section Card (`26px`)** | Full width inside `16px` horizontal margins, `cornerRadius: 26`, `cornerSmoothing: 0.8`, `bgCard`. Internal rows `minHeight: 56px`, `padding: [12, 20]`, `1px` inset hairline (`20px` left inset; omit on last row). | **Pressed:** Full-row rounded highlight. **Disabled:** `0.4` opacity. |
| **Dual-Action Switch Row** | Standard row + vertical `1px x 24px` divider separating text tap target from `46 x 26px` pill toggle (`#0381FE` active / `#8E8E9366` off, `20px` white knob). | **On / Off:** Distinct track color + thumb position; never rely on color alone. |
| **Bottom-Anchored Dialog** | Width = viewport minus `24px`, anchored `16–24px` above gesture bar, `28px` radius, `bgElevated`. Side-by-side `Cancel` \| `Confirm` (`44px` tall, `1px` center divider or pill CTAs). | **Overlay:** `#00000059` dim scrim behind dialog. |
| **Floating Pill Nav Bar** | `60px` tall, `9999px` radius, suspended `16px` above gesture bar, 3–4 evenly spaced items (`instanceSwap` `24px` icon + `12px` label). | **Active:** `accentSoft` pill capsule + `accentPrimary` icon/label. **Rest:** `textSecondary`. |
| **Now Bar (Live Activity Pill)** | `48–56px` tall pill (`9999px` radius), leading circular artwork/app icon, middle 1–2 line concise status, trailing quick action (`play/pause` or dismiss). | **Expanded / Compact:** Tapping expands live media/timer sheet above bottom edge. |
| **Search Pill & Filter Chips** | Search: `48px` tall, `9999px` radius, `bgCard`, leading magnifier + trailing mic. Chips: `36px` tall pill, `padding: [0, 16]`. | **Selected Chip:** `accentPrimary` fill + white text (or `accentSoft` + `accentPrimary`). |

---

## 6. Concrete Do vs. Don't Pairs

| Do (Native Samsung One UI) | Don't (Generic / Cross-OS Defect) |
| :--- | :--- |
| Reserve the **upper 35–40%** as a calm Viewing Area and place controls/dialogs in the **lower 60–65% thumb zone**. | Do NOT cram primary action buttons, tabs, or confirmation dialogs into the top half of a tall Galaxy screen. |
| Use **`26px` radius + `cornerSmoothing: 0.8`** uniformly across all grouped blocks over `#F6F6F8` (Light) or **AMOLED `#000000` -> `#17171A` (Dark)**, with **`20px` left-inset** `1px` internal row dividers. | Do NOT mix `0.6`/`0.8` smoothing, use sharp `0px`/`4px` corners, iOS `10pt` grouped blocks, edge-to-edge row borders, or muddy drop shadows between cards. |
| Reserve every top-level screen's upper zone for a calm Viewing Header (including Radar/Locations), use crisp `⋮` (`MoreVert`) + uniform action icon sizes, canonical stock Android 17 cellular bars, and multi-path weather icons + thick `8px` pill range tracks. | Do NOT start a screen directly with a map card at `y=52`, draw `More` as 3 thick pill blobs, render legacy cellular triangles or 1-primitive sun circles, combine unrelated metrics (`Wind · AQI`) with bare numbers, or display literal template labels like `"Now Bar"` as UI copy. |
| Frame screens with the canonical **stock Android 17** `Chrome/Android-StatusBar` component (`12:30` bold + exact centered `18 × 18dp` punch-hole + **Cellular → Wi-Fi → solid horizontal battery** w/ right nub) + bottom gesture bar. | Do NOT use legacy vertical batteries, hand-redraw inconsistent status bars, or leak iOS `9:41`, Dynamic Island cutouts, double-bezel iOS batteries, iOS Liquid Glass tabs, or desktop window chrome. |
| Include distinct `instanceSwap` icons with crisp `2px` rounded strokes across floating nav/list rows. | Do NOT repeat a single placeholder icon or draw 1-primitive circles/squares inside icon slots. |
| Anchor confirmation dialogs in the **lower third** with generous `Cancel` \| `Confirm` thumb buttons. | Do NOT drop tiny centered desktop-style modals in the middle-top of the screen. |
