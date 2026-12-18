# Apple Human Interface Guidelines (HIG) — Design Language Preset

Load this preset **only** when the user explicitly requests Apple HIG / iOS / iPadOS / macOS styling.

---

## 1. Layout & Grid Rules

- **Base Grid:** `8pt` structural grid (`4pt` fine alignment for icons, hairlines, and compact controls).
- **Safe Areas & Viewports:**
  - iPhone (Standard): `390 x 844` or `393 x 852` — top status bar/Dynamic Island safe area `54–59pt`, bottom Home Indicator safe area `34pt`, `16pt` (`20pt` on larger screens) horizontal content inset.
  - iPad: `834 x 1194` or `1024 x 1366` — sidebar + detail split view (`320pt` sidebar), `20–24pt` content margins.
  - macOS Desktop: `1280 x 800` or `1440 x 900` — translucent sidebar (`220–260pt`), `52pt` unified toolbar, `20pt` window padding.
- **Hit Targets:** Minimum `44 x 44pt` touch targets on iOS/iPadOS; compact `22–28pt` pointer targets on macOS.

---

## 2. Typography Scale & Cross-OS Fallback Fonts

- **Primary Font Family:** `SF Pro` (`SF Pro Display` for `>= 20pt`, `SF Pro Text` for `< 20pt`) when installed on macOS; metric-compatible open-source fallback **`Inter`** (bundled OFL in FigCraft) on Windows/Linux. Monospace: `SF Mono` -> **`Liberation Mono`**.
- **Font-Conflict Precedence:** `SF Pro` and its cross-OS fallback `Inter` take strict precedence over generic font bans.
- **iOS Dynamic Type Scale (Default / Large):**
  - `Large Title`: `34 / 41` Bold (`+0.37pt`)
  - `Title 1`: `28 / 34` Bold (`+0.36pt`)
  - `Title 2`: `22 / 28` Bold (`+0.35pt`)
  - `Title 3`: `20 / 25` Semibold (`+0.38pt`)
  - `Headline`: `17 / 22` Semibold (`-0.41pt`)
  - `Body`: `17 / 22` Regular (`-0.41pt`)
  - `Callout`: `16 / 21` Regular (`-0.32pt`)
  - `Subheadline`: `15 / 20` Regular (`-0.24pt`)
  - `Footnote`: `13 / 18` Regular (`-0.08pt`)
  - `Caption 1`: `12 / 16` Regular (`0pt`)
  - `Caption 2`: `11 / 13` Regular (`+0.07pt`)

---

## 3. Color & Surface Token Structure

Organize `00 - Design System` color variables using Apple semantic roles:

- **Backgrounds (Standard & Grouped):** `systemBackground`, `secondarySystemBackground`, `tertiarySystemBackground`; `systemGroupedBackground`, `secondarySystemGroupedBackground`, `tertiarySystemGroupedBackground`.
- **Labels & Fills:** `label`, `secondaryLabel`, `tertiaryLabel`, `quaternaryLabel`; `systemFill`, `secondarySystemFill`, `separator` (0.5pt hairline feel), `opaqueSeparator`.
- **Materials & Vibrancy:** Represent translucent Chrome (`thinMaterial`, `regularMaterial`, `thickMaterial`) using translucent fills (`72–85%` opacity) + subtle background blur + crisp `0.5–1px` top/bottom hairline borders on navigation bars, tab bars, and sheets.
- **System Accent & Semantics:** `accentColor` (single strong tint color, e.g., `#007AFF` light / `#0A84FF` dark), `systemGreen`, `systemOrange`, `systemRed`.

---

## 4. Corner Radii (Continuous Curves)

Use smooth/continuous corner geometry consistently across nested elements (`innerRadius = outerRadius - padding`):

- `Small Control / Field`: `10pt` (grouped list rows, text fields, segmented controls)
- `Standard Button / Banner`: `12pt` (large primary buttons, compact cards)
- `Card / Widget`: `16pt–20pt` (content cards, media tiles)
- `Modal Sheet / Dialog`: `24pt–32pt` (bottom sheets, alerts)
- `Pill / Capsule`: `9999pt` (capsule buttons, search fields, floating badges)

---

## 5. Component Patterns

- **Navigation Bar (iOS):** Large Title header (`34pt` Bold left-aligned) collapsing into a `44pt` inline bar with centered `17pt` Semibold title and tinted text/SF-style icon actions.
- **Tab Bar (iOS):** `49pt` + `34pt` bottom safe area (`83pt` total), translucent material fill, 3–5 concise tabs with icon + `10–11pt` label; active tab uses `accentColor`.
- **Inset Grouped Lists:** Signature iOS settings/detail pattern — `secondarySystemGroupedBackground` rounded container (`10–12pt` radius) inside `systemGroupedBackground`, `44pt+` row height, `16pt` left-inset hairline dividers, right-aligned chevrons or values.
- **Sheets & Popovers:** Top grabber handle (`36 x 5pt`, `9999pt` radius) on bottom sheets; clear `Cancel` (leading) and `Done` / primary action (trailing) in sheet header.
- **Segmented Control:** `32pt` height pill/rounded container (`8–9pt` radius) with subtle elevated white/dark thumb segment.

---

## 6. Light & Dark Mode Conventions

- Maintain `Light` and `Dark` modes in `00 - Design System` variables.
- **Light Mode:** `systemBackground = #FFFFFF`, `systemGroupedBackground = #F2F2F7`, `secondarySystemGroupedBackground = #FFFFFF`, `label = #000000`, `secondaryLabel = rgba(60,60,67,0.6)`.
- **Dark Mode (Elevated vs Base):** Base `systemBackground = #000000`, `secondarySystemBackground = #1C1C1E`, `tertiarySystemBackground = #2C2C2E` (sheets/modals step up to `#1C1C1E` / `#2C2C2E` so depth is visible without shadows).
- Adjust system tints slightly brighter in Dark Mode (`#0A84FF` vs `#007AFF`) and verify contrast via `inspect.contrast`.
