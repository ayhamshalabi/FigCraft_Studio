# Verified FigCraft 0.21.0 Motion & Prototype Recipes

> **On-Demand Reference:** Load **only** when running `/design-prototype` (or when exporting `03 - Motion Lab` timelines during `/figcraft-to-code`). Every command, enum, and payload below is verified against native `storytold/figcraft` (`v0.21.0`).

---

## 0. Critical FigCraft `0.21.0` Gotchas

1. **`dest` goes INSIDE `action`:** In `proto.interaction.add`, pass `{action: {type: "navigate", dest: <id>}}` — NOT `{action: {type: "navigate"}, dest: <id>}` (the latter fails with `action: missing field dest`). Top-level `dest` works only when `action` is omitted (click-navigate shorthand).
2. **Easing casing differs between `proto.*` and `motion.*`:**
   - `proto.interaction.add` / `variable.create {type: "easing"}`: **camelCase** — `"linear"`, `"easeIn"`, `"easeOut"`, `"easeInOut"`, `"easeInBack"`, `"easeOutBack"`, `"easeInOutBack"`, `"gentle"`, `"quick"`, `"bouncy"`, `"slow"`, `{customBezier: {x1, y1, x2, y2}}`, `{customSpring: {mass, stiffness, damping}}`.
   - `style.create {type: "animation"}` / `motion.keyframeEase`: **PascalCase** — `"Hold"`, `"Linear"`, `"EaseIn"`, `"EaseOut"`, `"EaseInOut"`, `"EaseInBack"`, `"EaseOutBack"`, `"EaseInOutBack"`, `"CustomBezier"`, `"SpringGentle"`, `"SpringQuick"`, `"SpringBouncy"`, `"SpringSlow"`, `"CustomSpring"`.
3. **One timeline per page & presenter separation:** `motion.timeline` is scoped to one page, and `proto.present` plays **`proto.*` transitions** between screens (not the Animation Tab timeline). Always build custom `motion.*` timelines on a dedicated **`03 - Motion Lab`** page so production screens never suffer `t=0` offset conflicts.
4. **Tagged `motion.keyframe` values:** Always wrap values as `{"Scalar": <num>}`, `{"Vec2": [<x>, <y>]}`, or `{"Color": ...}` — bare numbers like `"value": 0` are rejected.
5. **HTML export limits:** `file.exportPrototypeHtml` renders `smartAnimate` as a dissolve and omits overlays, scrolling, and variable colors. Prefer native FigCraft Presenter (`proto.present` / `proto.preview`) when demonstrating springs, overlays, or variable-mode switches.

---

## 1. Platform & `MOTION_INTENSITY` Calibration Matrix

| `MOTION_INTENSITY` | Scope & Character | Duration Range | Primary Easing / Spring |
| :--- | :--- | :--- | :--- |
| **`1–3` (Minimal / Crisp)** | Functional utility, dashboards, high-frequency flows | `0–180 ms` | `instant` / `dissolve`, `easeOut` (`EaseOut`) |
| **`4–6` (Balanced Default)** | Everyday apps, consumer mobile, modern SaaS | `180–280 ms` | `smartAnimate` + `quick` (`SpringQuick`) / `easeOut`, subtle `40–50 ms` stagger |
| **`7–10` (Expressive)** | Onboarding, brand moments, playful utilities | `280–450 ms` | `smartAnimate` + `bouncy` (`SpringBouncy`) / `customSpring` / `easeOutBack`, layered hero choreography |

| Active Design Language | Signature Motion Feel |
| :--- | :--- |
| **Apple HIG** | Fluid, natural spring physics (`gentle` / `quick`), horizontal `push` nav, bottom sheet `moveIn` (`top`), zero bouncy overkill on utility lists. |
| **Google Material 3 Expressive** | Expressive spatial springs (`bouncy` / `customSpring {mass: 1, stiffness: 380, damping: 28}`) for shapes/sheets; crisp `easeOut` (`180–240 ms`) for opacity/color effects; shared-element `smartAnimate`. |
| **Samsung One UI** | Calm, weighted lower-third sheet glides (`gentle`, `240–300 ms`), restrained header collapses, subtle card lifts. |
| **Microsoft Fluent 2** | Fast, crisp, restrained (`150–220 ms`, `easeOut`), short `8–16 px` vertical travel, zero playful overshoot on productivity surfaces. |

---

## 2. `"Motion"` Variable Collection & Reusable Animation Styles (`00 - Design System`)

```json
// 1. Motion timing & easing tokens (supports live Default <-> Reduced mode switching!)
{ "command": "variable.createCollection", "params": { "name": "Motion", "modes": ["Default", "Reduced"] } },
{ "command": "variable.create", "params": { "collection": "Motion", "name": "timing/navMs",   "type": "number", "values": { "Default": 260, "Reduced": 0 } } },
{ "command": "variable.create", "params": { "collection": "Motion", "name": "timing/sheetMs", "type": "number", "values": { "Default": 280, "Reduced": 120 } } },
{ "command": "variable.create", "params": { "collection": "Motion", "name": "timing/tapMs",   "type": "number", "values": { "Default": 150, "Reduced": 0 } } },
{ "command": "variable.create", "params": { "collection": "Motion", "name": "timing/navEase", "type": "easing", "values": { "Default": { "customSpring": { "mass": 1, "stiffness": 380, "damping": 32 } }, "Reduced": "linear" } } },
{ "command": "variable.create", "params": { "collection": "Motion", "name": "timing/uiEase",  "type": "easing", "values": { "Default": "easeOut", "Reduced": "linear" } } },

// 2. Reusable Animation Styles on 00 - Design System (PascalCase easing!)
// kind: Position | Scale | Rotation | Size | Opacity
{ "command": "style.create", "params": { "type": "animation", "name": "Motion/EntranceFade", "value": { "kind": "Opacity",  "duration_ms": 240, "delay_ms": 0,  "easing": "EaseOut" } } },
{ "command": "style.create", "params": { "type": "animation", "name": "Motion/EntranceRise", "value": { "kind": "Position", "duration_ms": 300, "delay_ms": 60, "easing": "SpringQuick" } } },
{ "command": "style.create", "params": { "type": "animation", "name": "Motion/PopScale",     "value": { "kind": "Scale",    "duration_ms": 260, "delay_ms": 0,  "easing": "SpringBouncy" } } }
```

---

## 3. Interactive Prototype Patterns (`proto.*` — Active Screens Page)

```json
// Screen-to-screen smartAnimate + bound Motion variables (always put `dest` inside `action`!)
{ "command": "proto.interaction.add", "params": { "id": "<card_id>", "trigger": { "type": "onClick" }, "action": { "type": "navigate", "dest": "<detail_screen_id>" }, "transition": { "type": "smartAnimate" }, "durationMs": 260, "easing": "quick" } },
{ "command": "proto.interaction.bind", "params": { "id": "<card_id>", "index": 0, "field": "duration", "variable": "timing/navMs" } },
{ "command": "proto.interaction.bind", "params": { "id": "<card_id>", "index": 0, "field": "easing", "variable": "timing/navEase" } },

// Back action (no dest required)
{ "command": "proto.interaction.add", "params": { "id": "<back_btn_id>", "trigger": { "type": "onClick" }, "action": { "type": "back" }, "transition": { "type": "push", "direction": "right" }, "durationMs": 240, "easing": "easeOut" } },

// Bottom sheet overlay (close_on_outside: true) + dismiss button
{ "command": "proto.interaction.add", "params": { "id": "<filter_btn_id>", "trigger": { "type": "onClick" }, "action": { "type": "openOverlay", "dest": "<sheet_id>", "position": "bottomCenter", "close_on_outside": true }, "transition": { "type": "moveIn", "direction": "top" }, "durationMs": 280, "easing": "gentle" } },
{ "command": "proto.interaction.add", "params": { "id": "<close_btn_id>", "trigger": { "type": "onClick" }, "action": { "type": "closeOverlay" }, "transition": { "type": "moveOut", "direction": "bottom" }, "durationMs": 220, "easing": "easeOut" } },

// Rapid tab bar switch (crisp dissolve — never slow slide on peer tabs)
{ "command": "proto.interaction.add", "params": { "id": "<tab_id>", "trigger": { "type": "onClick" }, "action": { "type": "navigate", "dest": "<tab_screen_id>" }, "transition": { "type": "dissolve" }, "durationMs": 150, "easing": "easeOut" } },

// Component micro-interaction (hover / press -> changeTo variant inside a componentSet)
{ "command": "proto.interaction.add", "params": { "id": "<btn_default_variant_id>", "trigger": { "type": "onPress" }, "action": { "type": "changeTo", "dest": "<btn_pressed_variant_id>" }, "transition": { "type": "smartAnimate" }, "durationMs": 120, "easing": "quick" } },

// Timed splash / toast auto-advance (afterDelay in ms)
{ "command": "proto.interaction.add", "params": { "id": "<splash_screen_id>", "trigger": { "type": "afterDelay", "ms": 1400 }, "action": { "type": "navigate", "dest": "<home_screen_id>" }, "transition": { "type": "dissolve" }, "durationMs": 260, "easing": "easeInOut" } },

// Live Light/Dark or Default/Reduced toggle inside presenter
{ "command": "proto.interaction.add", "params": { "id": "<reduce_motion_toggle_id>", "trigger": { "type": "onClick" }, "action": { "type": "setVariableMode", "collection": "Motion", "mode": "Reduced" } } },

// Flow label & presenter device frame
{ "command": "proto.flow.add", "params": { "start": "<entry_screen_id>", "name": "Main User Flow" } },
{ "command": "proto.settings", "params": { "page": "<screens_page_id>", "background": "#111318" } }
```

*(Also supported: `onHover`, `onDrag`, `mouseEnter`, `mouseLeave`, `mouseDown`, `mouseUp`, `keyPress {key}`, `scrollTo {offset: [x, y]}`, `swapOverlay`, `setVariable {variable, expression}`, `conditional`.)*

---

## 4. Animation Tab / Timeline Recipes (`motion.*` — Dedicated `03 - Motion Lab` Page)

### A. Verified Timeline Track Names (`motion.keyframe`)
`Position`, `Scale`, `Rotation`, `Width`, `Height`, `Opacity`, `Corner radius`, `Font size`, `Line height`, `Letter spacing`, `Fill`, `Gradient start`, `Gradient end`, `Gradient width`, `Stroke`, `Stroke weight`, `Shadow X`, `Shadow Y`, `Shadow blur`, `Shadow color`, `Layer blur`, `Stop <n> position`, `Stop <n> color`.

### B. Three Verified Timeline Patterns
```json
// Configure dedicated page timeline (one per page!)
{ "command": "motion.timeline", "params": { "page": "<motion_lab_page_id>", "duration": 1200, "fps": 60, "loop": false } },

// Pattern 1 — Two-state auto-keyframing (morphs every matched child name path like Smart Animate!)
{ "command": "motion.fromStates", "params": { "from": "<state_a_frame_id>", "to": "<state_b_frame_id>", "time": 0, "duration": 360, "ease": "EaseOut" } },

// Pattern 2 — Staggered entrance clips linked to 00 - Design System Animation Styles
// mode: "In" | "Out" | "Custom"
{ "command": "motion.clip", "params": { "ids": ["<header_id>"], "style": "Motion/EntranceFade", "mode": "In", "time": 0 } },
{ "command": "motion.clip", "params": { "ids": ["<hero_id>"],   "style": "Motion/EntranceRise", "mode": "In", "time": 60 } },
{ "command": "motion.clip", "params": { "ids": ["<card_id>"],   "style": "Motion/EntranceRise", "mode": "In", "time": 120 } },

// Pattern 3 — Custom keyframe tracks (tagged values: Scalar | Vec2 | Color) + PascalCase ease
{ "command": "motion.keyframe",     "params": { "ids": ["<card_id>"], "property": "Opacity",  "time": 0,   "value": { "Scalar": 0 } } },
{ "command": "motion.keyframe",     "params": { "ids": ["<card_id>"], "property": "Opacity",  "time": 300, "value": { "Scalar": 1 } } },
{ "command": "motion.keyframe",     "params": { "ids": ["<card_id>"], "property": "Position", "time": 0,   "value": { "Vec2": [0, 20] } } },
{ "command": "motion.keyframe",     "params": { "ids": ["<card_id>"], "property": "Position", "time": 300, "value": { "Vec2": [0, 0] } } },
{ "command": "motion.keyframeEase", "params": { "node": "<card_id>", "property": "Opacity",  "time": 0, "ease": "EaseOut" } },
{ "command": "motion.keyframeEase", "params": { "node": "<card_id>", "property": "Position", "time": 0, "ease": "SpringQuick" } }
```

### C. Exports (On Request in `/design-prototype`; Auto JSON/CSS in `/figcraft-to-code`)
```json
{ "command": "motion.export", "params": { "page": "<motion_lab_page_id>", "format": "json", "path": "motion.json" } },
{ "command": "motion.export", "params": { "page": "<motion_lab_page_id>", "format": "css",  "path": "motion.css" } },
// Video / image formats (respect GIF <= 50 fps & <= 1000 frames; MP4/WebM <= 240 fps & <= 3600 frames):
{ "command": "motion.export", "params": { "page": "<motion_lab_page_id>", "node": "<frame_id>", "format": "gif", "fps": 30, "scale": 1, "path": "preview.gif" } },
{ "command": "motion.export", "params": { "page": "<motion_lab_page_id>", "node": "<frame_id>", "format": "mp4", "fps": 60, "scale": 2, "path": "preview.mp4" } }
```
*(Audio tracks via `motion.audio` are opt-in only — never attach audio unless the user explicitly provides a sound file.)*

---

## 5. Motion Craft, Choreography & Review Discipline (`emilkowalski/skills`)

> Distilled from `emilkowalski/skills` (`MIT`, commit `82d613b20ae1`: `animate/`, `choreograph/`, `review-animations/`, `improve-animations/`, `find-animation-opportunities/`, `interrupt-ui/`, `animation-vocabulary/`, `prototype/`) — adapted strictly for FigCraft `proto.*` / `motion.*` with zero React/Swift/Expo/Sonner/runtime code.

### A. 4-Question Animation Gate (Before Adding Any Transition or Timeline)
1. **Frequency:**
   - `100+/day` (keyboard shortcuts, command palette toggle, core rapid ops) → **No animation (`0 ms`).** Skipping motion here is a win, not a shortcut.
   - `Tens/day` (peer tabs, dense list rows, repeated hovers/toggles) → Instant or minimal `≤150 ms` crossfade only.
   - `Occasional` (modals, sheets, drawers, toasts, filters) → Standard `180–300 ms`.
   - `Rare / first-run` (onboarding, empty-state reveal, completion celebration) → Expressive budget (`280–450 ms`).
2. **Purpose (must name one):** Feedback · Spatial consistency (show where it came from/went) · State indication · Bridging a jarring jump · Explanation (onboarding/marketing) · Delight *(Rare tier only)*.
3. **Duration budget:** Press feedback `100–160 ms` · Tooltips/small popovers `125–200 ms` · Dropdowns/selects `150–250 ms` · Modals/sheets/drawers `200–450 ms`.
4. **Physicality floor:**
   - **Never `easeIn` / `EaseIn` on UI entrances** (starts slow and delays the exact moment the user is watching). Use `easeOut`/`EaseOut` or springs.
   - **Never `scale(0)`:** Start entrances at `0.90–0.97` + `opacity: 0`. Scale popovers/menus from their **trigger**, not screen center.
   - **Cap opportunity sweeps** at the `5–7` highest-leverage moments per app (ordered by user impact, never novelty).

### B. Choreography Rules (`03 - Motion Lab` & `proto.*`)
- **One entrance per container:** Never slide a parent panel *and* stagger its children — if the panel moves in, its content rides already settled.
- **Cast 4 roles before keyframing:** **Lead** (moves first, travels furthest, settles last) · **Support** (shorter/smaller follow) · **Decoration** (pills/badges/dividers fade only, or stay still) · **Static** (everything else).
- **No uniform metronome staggers:** Vary delay, distance, and duration by visual importance (group title + first sentence on beat `0`). Product UI: **`30–80 ms`** steps, total **`< ~300 ms`** (for long lists, stagger only the first handful — never make item 20 wait `20×`). Hero/first-run waves may use `100–150 ms` steps.
- **No stagger on high-frequency UI:** Menus, command palettes, peer tab content, and daily list rows appear together.
- **Shared timing family & asymmetric feel:** Sub-parts of one component share one easing family (never an `easeInOut` body inside an `easeOut` drawer). Deliberate phases (press/hold/destructive confirm) move slightly slower than the system's snappy release.
- **2-axis morphs & Carry:** For Dynamic-Island-like width+height morphs between dense states, exit old content briefly before entering new so busy layouts never collide. Move parent containers (`Carry`) rather than hand-keyframing every child.
- **Reading direction:** Align `push` / reveal direction to reading order — **mirror horizontal `push` directions in RTL** (`left` ↔ `right`).

### C. Motion Review, Interruptibility Handoff & Shared Vocabulary
- **Quick `motion.*` / `proto.*` audit checklist:** Every transition passes the Frequency Gate · zero `easeIn`/`EaseIn` entrances · zero `scale(0)` · consistent `"Motion"` token bindings (`Default` ↔ `Reduced`) · zero stacked parent+child entrances · `03 - Motion Lab` isolated from production screens · honest tradeoff note when comparing variants (each variant diverges on **one named axis** — e.g., *Quiet* vs *Tactile* vs *Expressive*).
- **Interruptibility contract (annotate for Phase 2 `/figcraft-to-code`):** Animate from *current* position/velocity (never restart from zero), update state immediately on click (never gate behind `isAnimating`), set `pointer-events: none` on closing overlays, and cancel stale timers on rapid toggles. *(See `references/code-polish-checklist.md` §2.)*
- **Compact Motion Vocabulary:** *Continuity / Morph* (shared layer persists across states) · *Origin-aware* (expands from trigger) · *Crossfade* (simultaneous exit/enter) · *Stagger* (cascaded non-uniform entrance) · *Damping / Overshoot* (spring settle firmness) · *Asymmetric timing* (weightier press vs faster release).
