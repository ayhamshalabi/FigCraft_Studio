# watchOS Native Platform Spec (FigCraft Edition)

> **On-Demand Reference:** Load **only** when designing Apple Watch screens, Complications, or glanceable wrist flows. Adapted from `ehmo/platform-design-skills` (`skills/watchos/`, **MIT License**).

## 1. Hardware Frame Dimensions (Exact)
| Device | Width × Height | Corner Radius |
| --- | --- | --- |
| 41mm (Series 9) | `176×215 px` | `36 px` |
| 45mm (Series 9) | `198×242 px` | `39 px` |
| 42mm (Series 10) | `180×220 px` | `37 px` |
| 46mm (Series 10) | `205×251 px` | `40 px` |
| 49mm (Ultra 2) | `205×251 px` | `40 px` |

*(Always design on a **true black `#000000` canvas** so OLED bezels disappear seamlessly into hardware edges.)*

## 2. Glanceable Typography & Layout
- **2-second glance rule:** One primary idea or metric per screen — zero cluttered dashboards, zero dense paragraphs, zero multi-step forms.
- **Minimum readable sizes:** **Body `>= 16pt`**, **Titles `>= 18pt`**, high contrast against pure `#000000`. Prefer bold optical hierarchy and tabular numerals (`tnum`) for live metrics/timers.
- **Large full-width rounded controls** spanning the safe area inside curved corners; avoid tiny corner buttons (`>= 44pt` hit area where feasible; max 2 controls per row).
- **No iOS chrome:** Never place iPhone status bars, Dynamic Islands, or Home Indicators on watch faces.

## 3. Navigation & Digital Crown
- **Vertical scroll:** Primary interaction via Digital Crown (with subtle top-right scroll indicator) for single-view long content.
- **Horizontal `TabView` pages:** Distinct top-level peer views with centered bottom page dots.
- **`NavigationStack` push/pop:** Hierarchical drill-down (top-left back pill `<`).
- **Modal sheets:** Focused confirmation or quick picker only.
- **Haptics note (handoff):** Map events cleanly (`.notification`, `.directionUp`, `.directionDown`, `.success`, `.failure`, `.retry`, `.start`, `.stop`, `.click` for Crown detents).

## 4. Complications & Always-On Display
- **4 core complication families:**
  - `accessoryCircular` — small circle (single metric, icon, or radial `arc` gauge).
  - `accessoryCorner` — curved top-corner gauge/label pair.
  - `accessoryRectangular` — wide block (short multi-line summary, sparkline, or next event).
  - `accessoryInline` — single text line above clock.
- **Always-On Display (AOD) variant:** Dim/simplify high-saturation fills, hide rapidly ticking sub-second elements, keep critical numerals legible in low-luminance monochrome.

## 5. watchOS Anti-Patterns
- Body text `<16pt`, low-contrast gray on dark grey, or non-black outer backgrounds exposing screen bezel seams.
- Dense 3-column card grids, hamburger menus, or text-entry keyboards as primary workflows.
- Reusing iPhone widgets/tab bars verbatim on a `176–205px` viewport.
