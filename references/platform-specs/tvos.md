# tvOS 10-Foot UI Platform Spec (FigCraft Edition)

> **On-Demand Reference:** Load **only** when designing Apple TV / living-room 10-foot UI screens (`1920×1080` or `3840×2160` 4K). Adapted from `ehmo/platform-design-skills` (`skills/tvos/`, **MIT License**).

## 1. Canvas, Safe Area & 10-Foot Viewing Scale
- **Resolutions:** Design artboards at **`1920×1080`** (1× reference) or **`3840×2160`** (4K artwork).
- **Overscan safe area:** Keep all critical text, navigation, and actions inside a **`60 pt` inset margin** from all four edges.
- **Type scale (distance-tested — Medium weight minimum!):**

| Element | Minimum Size | Recommended Size |
| --- | --- | --- |
| Large headers | `64 pt` | `76–96 pt` |
| Titles | `48 pt` | `52–76 pt` |
| Buttons | `29 pt` | `35–38 pt` |
| Body text | **`29 pt`** | `31–35 pt` |
| Secondary labels | **`25 pt`** | `29 pt` |

*(Thin/Light weights disappear on living-room TV panels from 10 feet away — use **Medium** or heavier. **Font Rule:** `SF Pro Display` when installed; `Inter` strictly as a missing-OS-font fallback.)*

## 2. Focus-Based Navigation & Siri Remote
- **Always show one unmistakable focused element:** Design an explicit **Focused** card/button state with lifted scale, crisp border/glow halo, brighter title, and **3-layer parallax** spec (handoff notes): Background `1–2pt` · Midground artwork `3–5pt` · Foreground text/badge `5–8pt`.
- **Top Tab Bar (NOT bottom!):** Place concise top-level navigation centered/leading at the top of the screen; hide/dim seamlessly during playback.
- **Large focusable cards:** Minimum **`250×150 pt`** tiles with generous gaps so swipe gestures on the Siri Remote never overshoot ambiguously.
- **Scroll hint via content peek:** Thin scrollbars vanish across a room — partially reveal the next card off the right/bottom edge (use `state-machines.md` §4 peeking-carousel math).
- **Top Shelf:** Design full-bleed hero carousel/featured artwork with clean contrast gradient scrims beneath titles & CTAs.

## 3. Media Playback & Forms
- Keep playback overlays minimal: scrubber bar, elapsed/remaining tabular timestamps (`tnum`), crisp Play/Pause + skip + audio/subtitle controls.
- Avoid long on-screen forms — pre-fill, use profile tiles, or offload complex text entry to a companion phone QR/code screen.

## 4. tvOS Anti-Patterns
- Bottom tab bar (iOS habit) or hamburger menus (no tap-to-reveal on TV).
- Body copy `<29pt`, Thin/Light font weights, or dense paragraphs unreadable from 10 feet.
- Small targets `<250×150pt`, thin scrollbars, pull-to-refresh, pinch-to-zoom, or transient toast notifications (use persistent banners or modal alerts instead).
