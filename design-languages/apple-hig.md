# Apple Human Interface Guidelines (HIG) — Native Platform Guide

> **On-Demand Guide:** Load **only** when the user explicitly requests Apple HIG, iOS, iPadOS, or macOS styling.  
> **Official Reference:** `developer.apple.com/design/human-interface-guidelines/` (Liquid Glass, Materials, Layout, Typography, SF Symbols).

---

## 1. Philosophy & Visual Signature

Apple HIG is built on **hierarchy, harmony, and consistency** — the UI defers completely to the user's content. Unlike web templates or boxy dashboards, a native Apple screen establishes depth through **optical light, translucency, atmospheric full-bleed color, concentric continuous curves, and restrained typography** rather than heavy shadows or opaque divider bars.

- **Content Layer vs. Control Layer:** Primary content (photos, skies, maps, lists, media) runs edge-to-edge behind navigation chrome. Controls and navigation float above on **Liquid Glass** — a distinct dynamic material that refracts, tints, and adapts to what scrolls beneath it.
- **Concentric Geometry:** Every nested corner shares a visual center (`innerRadius = max(0, outerRadius - padding)`), giving hardware bezels, sheets, cards, and inner buttons one cohesive continuous curvature.
- **Optical Restraint:** Use weight, opacity, and vertical breathing room before reaching for borders or extra backgrounds. Hero numbers in Weather, Clock, and Health breathe in `Thin`/`Light` display weights rather than heavy web bolding.
- **One Strong Accent:** Keep system controls neutral and reserve a single semantic `accentColor` (or domain status colors like UV yellow / AQI green) for interactive intent.
- **The iOS Slop Test:** Would a fluent iPhone user trust this screen, or spot a *"ported from a website"* tell (reinvented nav bars, web-shaped rectangular buttons, hover-only affordances, or actions stuffed into tab bars)? Default to native HIG controls (`44 x 44pt` touch targets, `11pt` text floor, `17pt` Body, edge-swipe back preserved) and express brand through tint, type, and imagery.

---

## 2. Layout & Navigation Decision Matrix

Choose the native Apple shell that matches the **app archetype** — never force a 4-tab bar onto every app.

| App Archetype | Viewport / Safe Areas | Navigation Shell | Content Topology |
| :--- | :--- | :--- | :--- |
| **Utility / Single-Focus** *(Weather, Stocks, Compass, Clock Timer)* | iPhone `402 x 874` (`62pt` top / `34pt` bottom) | **Minimal bottom toolbar** (`44–49pt`): Map/Utility icon left, pagination dots centered, List icon right (translucent/glass). **NO 4-tab bar.** | Full-bleed atmospheric gradient/imagery behind status bar; centered hero figure + 1–2 line summary; translucent rounded vibrancy modules stacked in `16–20pt` outer margins. |
| **Multi-Root App** *(Music, Photos, Mail, Fitness)* | iPhone `402 x 874` (`62pt` top / `34pt` bottom) | **Floating inset Liquid Glass capsule tab bar** (`56pt` tall, `9999pt` radius, inset `16–20pt` above Home Indicator), 3–5 concise tabs; optional detached circular Search capsule trailing right. | Large Title (`34pt Bold`) collapsing into `44pt` inline glass header; full-width vertical scroll with `20pt` gutters and card shelves. |
| **Settings / Inspector** *(Settings, Account, Preferences)* | iPhone `402 x 874` | Inline `44pt` nav bar (`Back` chevron left, centered `17pt Semibold` title). | `systemGroupedBackground` canvas with `10–12pt` **Inset Grouped List** blocks (`16pt` outer margin), `44pt+` rows, `16pt`-inset `0.5pt` hairlines. |
| **Dashboard / Health / Finance** *(Health, Wallet)* | iPhone `402 x 874` | Large Title + trailing circular avatar/glass action + floating tab capsule. | Asymmetric vertical summary stack: crisp white/elevated `#1C1C1E` `16–20pt` cards over `#F2F2F7`/`#000000` with embedded sparklines, rings, and range bars. |
| **iPad / List-Detail** | `834 x 1194` or `1024 x 1366` | Split View (`320pt` translucent sidebar + detail pane) or floating top capsule tab bar. | `20–24pt` margins, generous horizontal breathing room, modal sheets centered (`540–620pt` wide) rather than full-width. |
| **macOS Desktop** | `1280 x 800` or `1440 x 900` | `52pt` unified translucent toolbar with leading **traffic lights** (`#FF5F57`, `#FEBC2E`, `#28C840`, `12px` circles, `8px` gap) + `220–260pt` vibrant sidebar. | Content fills pane smoothly with `20pt` inset; compact `22–28pt` pointer hit targets; crisp `0.5–1px` pane separator. |

- **iPhone Hardware Chrome (Mandatory — iOS 27):** Build `Chrome/iOS-StatusBar` (`402 × 54pt` bar inside `62pt` top safe area, iPhone 17 / 17 Pro / 18 Pro `402 × 874pt` class) **once as a reusable component on `00 - Design System`** verbatim from `references/os-chrome-and-viz.md` §2A and instantiate it at `(0, 0)` on every screen — **centered Dynamic Island** (`x: 138.5, y: 11`, `125 × 37pt`, `#000000`, `9999pt` radius), left `9:41` (`17pt` Semibold centered in `0..138.5`), right cluster (`19.6 × 12.5` 4 rounder pill-capped bars + `17.5 × 12.5` softer 3-band Wi-Fi SVG + `26 × 13.5` double-bezel capsule battery w/ `1.5 × 4.5` right terminal pin). Never use `spaceBetween` around the island or redraw icons per screen. Bottom centered **Home Indicator** (`134 × 5pt`, `9999pt` radius, `8pt` from bottom).
- **Grid & Hit Targets:** `8pt` base grid (`4pt` fine alignment). Minimum `44 x 44pt` touch targets on iOS/iPadOS.

---

## 3. FigCraft 0.21.0 Material & Geometry Recipes

Use verified FigCraft engine properties — never fake Liquid Glass or vibrancy with opaque flat hex rectangles:

### A. Liquid Glass — `Regular` Variant (Tab Bar Capsule, Toolbar, Nav Pills)
```json
// 1. node.create / node.set
{
  "cornerRadius": 9999,
  "cornerSmoothing": 0.6,
  "fills": [{"type": "solid", "color": "#FFFFFF40"}],
  "strokes": [{"type": "solid", "color": "#FFFFFF59"}],
  "strokeWeight": 1,
  "strokeAlign": "inside",
  "strokeSides": [1, 1, 1, 1]
}
// 2. effect.add (native glass + subtle lift shadow)
{ "type": "glass", "effect": { "radius": 20, "refraction": 0.35, "depth": 8, "dispersion": 0.15, "lightAngle": -45, "lightIntensity": 0.55, "splay": 0.2 } }
{ "type": "dropShadow", "effect": { "color": "#00000024", "offset": [0, 8], "radius": 24, "spread": -4 } }
```
*(Dark mode tint: fill `#1C1C1E59`, rim stroke `#FFFFFF2E`. Use `Clear` glass variant — lower opacity `#FFFFFF1F` + higher refraction — **only** over rich photography/video/maps, adding a subtle scrim underneath for legibility. **Never stack glass on glass.**)*

### B. Atmospheric Full-Bleed Backdrop + Vibrancy Card (Weather, Media, Maps)
```json
// Screen backdrop (full-bleed edge-to-edge behind status bar)
{
  "fills": [{
    "type": "linearGradient",
    "from": [0.5, 0], "to": [0.5, 1],
    "stops": [
      {"position": 0.0, "color": "#1A4B7C"},
      {"position": 0.45, "color": "#3472A8"},
      {"position": 1.0, "color": "#6093BC"}
    ]
  }]
}
// Translucent vibrancy module card (blur, NOT nested glass-on-glass)
{
  "cornerRadius": 18,
  "cornerSmoothing": 0.6,
  "fills": [{"type": "solid", "color": "#12345452"}],
  "strokes": [{"type": "solid", "color": "#FFFFFF29"}],
  "strokeWeight": 0.75,
  "strokeAlign": "inside"
}
// effect.add
{ "type": "backgroundBlur", "effect": { "radius": 24 } }
```

### C. Hero Optical Numeral & Temperature / Range Micro-Viz
```json
// Weather / Clock Hero Numeral (Thin/ExtraLight — never Bold!)
{
  "fontFamily": "SF Pro Display",
  "fontWeight": 200,
  "fontSize": 92,
  "lineHeight": 92,
  "letterSpacing": -2,
  "features": {"tnum": true}
}
// 7-Day Temperature Range Bar (inside 6px tall pill track)
{
  "cornerRadius": 9999,
  "fills": [{
    "type": "linearGradient",
    "from": [0, 0.5], "to": [1, 0.5],
    "stops": [
      {"position": 0.0, "color": "#5AC8FA"},
      {"position": 0.5, "color": "#FFD60A"},
      {"position": 1.0, "color": "#FF9500"}
    ]
  }]
}
```
- **Gauges & Compass Rings:** Use `ellipse` with `arcStart`, `arcSweep`, `arcInner` (e.g., `arcStart: 135, arcSweep: 270, arcInner: 0.85`) plus a circular indicator dot — zero flat text-only metric boxes.
- **Icons:** Check `icons.libraries`; otherwise pull offline from bundled `phosphor` (`light`/`regular`/`fill`) or `lucide` via `scripts/get-icon.*` -> `vector.generate {svg}` (or author crisp SF Symbols-style multi-path SVGs, e.g., layered sun `#FFD60A` + white cloud path) and bind child `VECTOR`s to `"Color"` variables.

---

## 4. Typography & Color Systems

- **Primary Font:** `SF Pro Display` (`>= 20pt`), `SF Pro Text` (`< 20pt`), `SF Mono` (code/coords).
- **Cross-OS Bundled OFL Fallbacks:** **`Inter`** (UI/display, `fontWeight: 200–700`) and **`Liberation Mono`**. **Font Rule:** Use `SF Pro` when installed; use `Inter` strictly as a missing-OS-font fallback (never as a default custom-design choice).

### iOS Dynamic Type Ramp (Default Size — Full Optical Weights)

| Style | Size / Line | Weight | Tracking | Primary Use |
| :--- | :--- | :--- | :--- | :--- |
| `Hero Display` | `84–96 / 84–96` | `200` (Thin/Light) | `-2.0pt` | Weather temperature, Clock, single KPI hero |
| `Large Title` | `34 / 41` | `700` (Bold) | `+0.37pt` | Top-level scroll screen titles |
| `Title 1` | `28 / 34` | `700` (Bold) | `+0.36pt` | Modal / section hero headers |
| `Title 2` | `22 / 28` | `700` (Bold) | `+0.35pt` | Sheet headings, emphasized card values |
| `Title 3` | `20 / 25` | `600` (Semibold) | `+0.38pt` | Sub-screen headers, atmospheric city names |
| `Headline` | `17 / 22` | `600` (Semibold) | `-0.41pt` | Inline nav titles, row titles, CTA labels |
| `Body` | `17 / 22` | `400` (Regular) | `-0.41pt` | Reading copy, primary list labels |
| `Callout` | `16 / 21` | `400` (Regular) | `-0.32pt` | Secondary card summaries |
| `Subheadline` | `15 / 20` | `400` (Regular) | `-0.24pt` | Weather conditions, subtitles |
| `Footnote` | `13 / 18` | `400` (Regular) | `-0.08pt` | Card section captions (`UPPERCASE` on atmospheric modules) |
| `Caption 1` | `12 / 16` | `400` / `500` | `0pt` | Timestamps, secondary metadata |
| `Caption 2` | `11 / 13` | `500` (Medium) | `+0.07pt` | Tab bar labels, compact chart ticks |

### Semantic Light & Dark Color Tokens (`00 - Design System`)

> **Binding Rule:** Create these in the canonical `"Color"` collection with exact modes `["Light", "Dark"]` (always specify **both** modes explicitly, plus `ink/onAccent` and derived `{alpha}` scrim tokens). Bind every fill, stroke, text color, gradient stop, and `icons.insert` child `VECTOR` via `{$var: ...}` / `variable.bind` — never copy raw hex literals onto screens.

| Token | Light Mode | Dark Mode | Role |
| :--- | :--- | :--- | :--- |
| `systemBackground` | `#FFFFFF` | `#000000` | Primary flat screen canvas |
| `secondarySystemBackground` | `#F2F2F7` | `#1C1C1E` | Secondary panels / elevated sheets |
| `tertiarySystemBackground` | `#FFFFFF` | `#2C2C2E` | Stacked controls / elevated modal surface |
| `systemGroupedBackground` | `#F2F2F7` | `#000000` | Settings & grouped table backdrop |
| `secondarySystemGroupedBg` | `#FFFFFF` | `#1C1C1E` | Inset grouped card container |
| `label` | `#000000` | `#FFFFFF` | Primary text (`>= 4.5:1`) |
| `secondaryLabel` | `#3C3C4399` | `#EBEBF599` | Subtitles, metadata, icons |
| `tertiaryLabel` | `#3C3C434D` | `#EBEBF54D` | Placeholder text, disabled states |
| `separator` | `#3C3C434A` | `#54545899` | `0.5pt` hairline dividers |
| `accentColor` | `#007AFF` | `#0A84FF` | Primary interactive tint |
| `systemGreen` / `Orange` / `Red` | `#34C759` / `#FF9500` / `#FF3B30` | `#30D158` / `#FF9F0A` / `#FF453A` | Semantic status |

---

## 5. Component Blueprints & Interactive States

Always bind icons via `component.addProperty {type: "instanceSwap"}` on repeatable nav/row components so sibling items stay distinct.

| Component | Exact Anatomy & Sizing | Key States |
| :--- | :--- | :--- |
| **Floating Tab Bar Capsule** | `56pt` tall, `9999pt` radius, `padding: [6, 8]`, `Liquid Glass Regular`, 3–5 evenly spaced items (`24pt` SF Symbol + `10–11pt` label, `2pt` gap). | **Rest:** `#3C3C43CC` / `#FFFFFFB8` outline icon. **Selected:** Soft capsule inner pill (`#00000014` light / `#FFFFFF24` dark) + filled icon in `accentColor` (or white on dark). **Pressed:** Subtle scale/opacity feedback. |
| **Minimal Utility Bottom Toolbar** *(Weather/Maps)* | Full width, `49pt` + `34pt` safe area, `padding: [0, 20]`, `mainAlign: "spaceBetween"`. Left `22pt` icon button, centered `6pt` page dots (current = white + `12px` location arrow dot), right `22pt` list icon. | **Rest:** White `85%` over dark sky (or `label` on light). **Active:** `100%` opacity + `44pt` circular hit area. |
| **Navigation Header (Large → Inline)** | Expanded: `padding: [8, 16, 10, 16]`, `34pt Bold` left title, trailing `44pt` circular glass action (`x`/`+`/`...`). Collapsed: `44pt` tall glass bar, centered `17pt Semibold` title. | **Top:** Transparent over canvas. **Scrolled:** Liquid Glass / thin blur backing fades in seamlessly. |
| **Inset Grouped List Block** | `10–12pt` radius (`cornerSmoothing: 0.6`), `secondarySystemGroupedBg`, rows `minHeight: 44pt`, `padding: [11, 16]`, `16pt` left-inset `0.5pt` `separator` between rows (never below last row). | **Rest:** Clean flat fill. **Pressed:** `#E5E5EA` (light) / `#2C2C2E` (dark). **Disabled:** `0.4` opacity. |
| **Vibrancy Metric Module** *(2-col Weather tile)* | Square-ish (`height: 152–168pt`), `18pt` radius, `padding: [14, 16]`, `gap: 8`. Header row: `12pt` icon + `12pt` `UPPERCASE` `65%` white label. Body: `28–34pt` crisp value (allow wrap or compact phrasing — **never clip!**) + micro-viz + 1-line footnote. | **Rest:** Translucent vibrancy fill + `0.75px` rim. **Pressed/Expanded:** Slight luminance lift opening sheet. |
| **Hourly Forecast Strip** *(No nested cards!)* | Single horizontal vibrancy container (`padding: [14, 16]`), `1px` `18%` white header divider, 6 evenly spaced vertical columns (`Now`, `1 PM`...), `22–24pt` multicolor weather SVG, `17pt` Semibold temp — **zero boxes around individual hours**. | **Now:** Crisp `Semibold` label + optional live dot indicator. |
| **Forecast & Compass Precision** | Match section header counts strictly to rendered rows (`7-DAY FORECAST` renders **7 rows** — extend scrollable artboard height or label `5-DAY FORECAST` if capped). Keep **`>= 4px` inner clearance** between compass cardinal labels (`N`/`E`/`S`/`W`) and outer tick rings. | **Overflow:** Never clip final rows mid-card without intentional scroll cue. |
| **Segmented Control** | `32pt` tall, `9pt` radius (or `9999pt` capsule), `padding: 2`, `#7676801F` track. Active thumb: `#FFFFFF` (light) / `#636366` (dark), `dropShadow [0, 2, 6, #0000001F]`. | **Selected:** Elevated pill + `13pt Semibold`. **Rest:** `13pt Medium`. |
| **Bottom Sheet** | Top corners `28–32pt` (`cornerSmoothing: 0.6`), centered `36 x 5pt` `#3C3C434D` grabber `6pt` from top. Header: `Cancel` leading (or `44pt` circular glass `X`), centered `17pt Semibold` title, `Done` accent trailing. | **Dark mode:** Stepped `#1C1C1E` / `#2C2C2E` fill so elevation reads without shadows. |
| **Primary Button & Toggle** | Button: `50pt` tall, `12pt` or `9999pt` capsule, `accentColor` fill, `17pt Semibold` white. Toggle: `51 x 31pt` pill, `#34C759` active / `#78788029` off, `27pt` white knob with soft shadow. | **Disabled:** `#7878801F` fill + `tertiaryLabel` text. |

---

## 6. Concrete Do vs. Don't Pairs

| Do (Native Apple HIG) | Don't (Generic / Cross-OS Defect) |
| :--- | :--- |
| Use a minimal **Map · Page Dots · List** bottom toolbar for single-focus Weather/Clock utilities. | Do NOT slap a fake 4-tab bar (`Today / 7-Day / Radar / Cities`) onto an Apple Weather screen. |
| Render hero temperatures/clocks in `84–96pt` **`fontWeight: 200` (Thin/Light)** with `tnum`. | Do NOT render hero numerals in heavy `Regular`/`Bold` `48–56pt` web weights. |
| Apply `effect.add {type: "glass"}` or `backgroundBlur` + `cornerSmoothing: 0.6` + `0.75px` rim over full-bleed gradients. | Do NOT use muddy flat opaque navy/gray rectangles or stack glass on top of glass. |
| Draw crisp multicolor SF-style SVG icons (sun rays behind cloud, map folds, list lines). | Do NOT draw a Sun as a bare yellow circle, a Today tab as a flat circle, or a Radar map as two ovals. |
| Wrap or size metric text (`sizingH: "fill"`) with concise units so `"4 Moderate"` fits cleanly inside `padding: 16`. | Do NOT let fixed-width text clip past card edges (`"4 Moderat|"`). |
| Show the canonical **iOS 27** `Chrome/iOS-StatusBar` component (`9:41` + exact centered `125 × 37pt` Dynamic Island + rounder 4 stepped bars + 3-band Wi-Fi + capsule battery w/ pin) + `134 × 5pt` Home Indicator (or macOS left traffic lights). | Do NOT hand-redraw inconsistent status bars per screen, center the island with `spaceBetween`, or leak Android punch-hole cutouts, Material FABs, 3-button nav bars, or Windows caption controls. |
| Match row count to heading (`7-DAY FORECAST` = 7 rows), show precipitation `%` cues on rainy days, keep `>= 4px` clearance inside compass tick rings, and size city cards `>= 72–74pt` tall for `32pt` temp + H/L stacks under `padding: [12, 16]`. | Do NOT label a card `7-DAY FORECAST` with only 5 rows, hide rain `%` on wet peak days, let compass `N`/`S`/`12`/`mph` bboxes overlap, or clip stacked temps inside `66pt` city cards. |
| Sync `00 - Design System` hero text styles (`fontWeight: 200`/`300`) directly to rendered screens, use `>= 11pt` on all labels, and omit trailing periods on short metric captions (`"Dew point 54°"`). | Do NOT leave `S:1` text styles defined as `Regular` while overriding nodes locally, drop labels to `10pt`, or add sentence periods to short fragment labels. |
| Reserve tab bars strictly for 2–5 top-level sections, keep `>= 11pt` minimum text, and leave left-edge swipe-back unobstructed. | Do NOT put one-off actions inside a tab bar, ship sub-`11pt` micro-copy, or build web-style header chrome over safe areas. |
| Provide non-gesture alternatives for edge-swipe/long-press actions, show contextual rationale before permission prompts, and cap onboarding to `≤3` skippable pages. | Do NOT trap actions exclusively behind hidden gestures, fire cold permission prompts at launch, or force multi-step unskippable tutorials. |
