# Apple Human Interface Guidelines (HIG) — Native Platform Anatomy

Load this preset **only** when the user explicitly requests Apple HIG / iOS / iPadOS / macOS styling.  
**Official Reference:** `developer.apple.com/design/human-interface-guidelines/` (Liquid Glass, Materials, Layout, Typography, SF Symbols).

---

## 1. Native Chrome & Hardware Framing

- **iPhone (`390 x 844` or `393 x 852`):**
  - **Top Status Bar (`54–59pt` safe area):** Left-aligned time (`9:41` Semibold `15–17pt`), centered Dynamic Island cutout (`126 x 37pt`, pill radius), right-aligned SF cellular bars + Wi-Fi + horizontal rounded battery glyph.
  - **Navigation Header:** Large Title (`34pt` Bold left-aligned) scrolling into a `44pt` translucent/Liquid Glass inline bar with centered `17pt` Semibold title and tinted SF Symbol actions.
  - **Tab Bar:** Floating inset **Liquid Glass capsule** (`49–56pt` tall, `9999pt` radius, inset `16–20pt` horizontally above the bottom safe area) or translucent edge-to-edge bar with 3–5 concise icon + `10–11pt` label items; active tab uses `accentColor`.
  - **Bottom Home Indicator (`34pt` safe area):** Centered `134 x 5pt` pill bar (`9999pt` radius) `8pt` from bottom edge.
- **iPad (`834 x 1194` / `1024 x 1366`):** Split View with `320pt` translucent sidebar (or floating top capsule tab bar) + detail canvas, `20–24pt` margins.
- **macOS (`1280 x 800` / `1440 x 900`):** Leading **traffic-light window controls** (Close `#FF5F57`, Minimize `#FEBC2E`, Zoom `#28C840`, `12px` circles spaced `8px` apart) inside a `52pt` unified translucent toolbar paired with a `220–260pt` vibrant sidebar.
- **Grid & Hit Targets:** `8pt` base grid (`4pt` fine alignment), `16–20pt` iPhone horizontal insets; minimum `44 x 44pt` touch targets on iOS/iPadOS (`22–28pt` pointer targets on macOS).

---

## 2. Signature Materials, Surfaces & Depth

- **Liquid Glass (Controls & Navigation Layer):** Floating tab bars, toolbars, navigation capsules, and floating buttons sit on a distinct translucent layer above scrolling content — represented in FigCraft with translucent fills (`65–82%` opacity), background blur, subtle specular top highlight (`1px` `rgba(255,255,255,0.35)` light / `0.18` dark), and concentric corner curves. **Never stack glass on top of glass**, and keep primary scrolling lists/content readable on calm semantic surfaces.
- **Atmospheric / Full-Bleed Surfaces (Weather, Media, Fitness, Maps):** Let rich full-bleed sky/artwork gradients or imagery extend edge-to-edge behind the status bar and translucent vibrancy cards (`rgba(255,255,255,0.14–0.22)` or dark tinted `rgba(28,28,30,0.45)` + blur + hairline `0.5–1px` rim) rather than opaque flat web rectangles.
- **Standard & Grouped Semantic Tokens (`00 - Design System`, Light + Dark modes):**
  - **Light:** `systemBackground = #FFFFFF`, `systemGroupedBackground = #F2F2F7`, `secondarySystemGroupedBackground = #FFFFFF`, `label = #000000`, `secondaryLabel = rgba(60,60,67,0.6)`, `separator = rgba(60,60,67,0.29)` (`0.5pt` feel), `accentColor = #007AFF`.
  - **Dark (Base vs. Elevated):** `systemBackground = #000000`, `secondarySystemBackground = #1C1C1E`, `tertiarySystemBackground = #2C2C2E` (sheets/modals step up in luminance so depth reads without heavy shadows), `accentColor = #0A84FF`.
  - **System Semantics:** `systemGreen`, `systemOrange`, `systemRed`.

---

## 3. Typography Weights, Scale & Cross-OS Fallbacks

- **Font Family:** `SF Pro` (`SF Pro Display` `>= 20pt`, `SF Pro Text` `< 20pt`) on macOS; metric-compatible bundled OFL fallback **`Inter`** on Windows/Linux (`SF Mono` -> **`Liberation Mono`**). **Font-Conflict Precedence:** `SF Pro` / `Inter` always override generic font bans.
- **Authentic Weight Pairings:**
  - **Hero Numeric Displays** (Weather temperature, Clock, Health rings): `64–96pt` **Thin / Ultralight / Light** (`-1` to `-2pt` tracking, tabular figures) paired with crisp `17–20pt` Medium/Semibold labels.
  - **Dynamic Type Default Ramp:** `Large Title 34/41 Bold`, `Title 1 28/34 Bold`, `Title 2 22/28 Bold`, `Title 3 20/25 Semibold`, `Headline 17/22 Semibold (-0.41pt)`, `Body 17/22 Regular (-0.41pt)`, `Callout 16/21 Regular`, `Subheadline 15/20 Regular`, `Footnote 13/18 Regular`, `Caption 1 12/16 Regular`, `Caption 2 11/13 Regular`.

---

## 4. Iconography, Shapes & Component Idioms

- **SF Symbols Style:** Rounded-terminal vector icons matched to surrounding SF Pro text weight; support monochrome, hierarchical (layered opacity), palette, and multicolor semantic rendering (e.g., yellow sun + white cloud in Weather).
- **Concentric Continuous Curves (`innerRadius = outerRadius - padding`):**
  - `Small Control / Field`: `10pt` | `Primary Button / Banner`: `12pt` (or `9999pt` capsule) | `Card / Widget`: `16–22pt` | `Sheet / Alert`: `24–32pt` | `Capsule / Pill`: `9999pt`.
- **Native Controls:**
  - **Inset Grouped Lists:** `10–12pt` rounded `secondarySystemGroupedBackground` blocks over `systemGroupedBackground`, `44pt+` rows, `16pt` left-inset hairline dividers, right-aligned muted values + `chevron.right`.
  - **Segmented Control:** `32pt` tall translucent pill/rounded track (`8–9pt` or capsule) with elevated white/dark active thumb.
  - **Sheets:** Centered `36 x 5pt` top grabber pill, leading `Cancel` / trailing `Done` or circular glass close button.
  - **Sliders & Switches:** `51 x 31pt` pill toggle (`#34C759` active), thin `4pt` slider track with `28pt` circular white thumb + soft shadow.

---

## 5. Anti-Patterns / Never Mix Checklist

- **NEVER** use Android status bars, punch-hole camera cutouts, 3-button Android nav bars, Material FABs, or Windows title bars on Apple HIG screens.
- **NEVER** put flat opaque web-style solid headers or hard white rectangular cards onto atmospheric iOS apps (Weather, Maps, Media) where edge-to-edge vibrancy and translucent material cards belong.
- **NEVER** stack Liquid Glass on top of Liquid Glass or apply heavy blur to dense primary scrolling text lists.
- **NEVER** render hero Weather/Clock numerals in heavy `Bold`/`Black` web-marketing weights when HIG calls for `Thin`/`Light` optical display elegance.
- **NEVER** use sharp `0px` corners, heavy dark Android-era drop shadows, or non-concentric mismatched radii inside nested containers.
