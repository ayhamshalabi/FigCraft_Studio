# visionOS Spatial Platform Spec (FigCraft Edition)

> **On-Demand Reference:** Load **only** when designing Apple Vision Pro / spatial computing window mockups, Ornaments, or immersive-space overlays. Adapted from `ehmo/platform-design-skills` (`skills/visionos/`, **MIT License**).

## 1. Spatial Distance, Placement & Ergonomics
- **Comfortable viewing distance:** Place primary 2D **Windows** at **`1–2 m`** in the user's forward hemisphere (never behind the user; never force full-body rotation).
- **Personal space floor:** Keep interactive content **no closer than `~0.5 m`**.
- **World-anchored, never head-locked:** UI stays anchored in space (head-locked UI causes motion sickness and feels claustrophobic).
- **Progressive immersion:** Default to **Shared Space** (floating glass window) before moving to **Volumes** or **Full Immersive Spaces** — never trap users abruptly.

## 2. Eye & Hand Target Sizing (CRITICAL)
Eye tracking carries inherent imprecision — targets must be **significantly larger than iOS `44pt`**:

| Element | Minimum Size | Recommended Size |
| --- | --- | --- |
| Buttons / close / dismiss / toolbar items | **`60 pt`** | `60–80 pt` |
| List rows | **`60 pt` height** | `80 pt` height |
| Tab bar items | **`60 pt`** | `72 pt` |
| 3D interactive objects | `60 pt` equivalent | Scale to viewing context |

- **Gaze hover state is mandatory:** Every interactive target displays a subtle specular highlight / lift on look so users immediately know what is selectable (tap = look + pinch; drag = look + pinch-hold-move; zoom = two-hand pinch; rotate = two-hand twist).
- **Never track gaze as content telemetry** — gaze serves strictly for system targeting.

## 3. Windows, Ornaments & Glass Materials
- **System Glass material (never opaque slabs in Shared Space):** Windows use adaptive frosted glass (`effect.add {type: "glass"}` / `backgroundBlur` + crisp `1px` bright edge highlight) so light/environment bleeds naturally through.
- **No stacked dark/opaque boxes inside glass** creating visual holes; rely on subtle light specular washes (`white 8–14%`) and typography weight rather than heavy colored borders.
- **Ornaments (detached floating bars):** Anchor vertical **tab bar ornaments** (`60–72pt` items) to the **leading outer edge** of the window, and secondary **toolbars / playback controls** floating slightly forward and below/above the main window frame — keeping the canvas uncluttered.
- **Generous rounded geometry:** Soft continuous window corners (capsule buttons/pills inside rounded glass panes).
- **Typography:** Prefer crisp Medium/Semibold legibility (`>= 17pt` equivalents for body; avoid ultra-thin low-contrast grey over translucent pass-through backdrops). **Font Rule:** `SF Pro` when installed; `Inter` strictly as a missing-OS-font fallback.

## 4. visionOS Anti-Patterns
- Interactive buttons/icons `< 60pt` (unreliable gaze selection).
- Opaque white/black rectangular windows punching visual holes in Shared Space.
- Head-locked HUDs, forced full immersion, or placing primary panels outside the forward field of view.
- Missing gaze-hover affordances or flat "cardboard cutout" 3D volumes lacking side depth.
