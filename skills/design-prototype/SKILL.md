---
name: design-prototype
description: >-
  Manual trigger only (/design-prototype). Wires interactive FigCraft prototype
  flows with UI-matched transitions, springs, micro-interactions, and reusable
  Motion tokens (proto.*), plus custom Animation Tab timelines (motion.*) on a
  dedicated 03 - Motion Lab page. Invoke only when the user explicitly runs
  /design-prototype or asks to animate or connect screens into a prototype; do
  not auto-trigger on static layout edits or code generation.
---

# Design Prototype & Motion (`/design-prototype`)

Turn approved FigCraft screens into an **animated, interactive prototype** using both of FigCraft `0.21.0`'s native engines — **screen-to-screen prototype transitions (`proto.*`)** and **Animation Tab keyframe timelines (`motion.*`)** — zero external web server required.

> **Pre-Flight Check:** Follow `skills/design-ui/SKILL.md` (§0 Pre-Flight MCP Connection Guard) before invoking any FigCraft MCP tool. Load [`references/motion-recipes.md`](../../references/motion-recipes.md) on demand for verified `0.21.0` schemas, easing casing rules, and platform presets. When wiring a multi-state single-component workbench (`02 - State Matrix`), also load [`references/state-machines.md`](../../references/state-machines.md) §1 for reachable-state grouping and out-of-system switcher rules.

---

## Step 1 — Inventory Screens & Confirm Motion Plan (1 Table, Before Mutating)

1. Inspect only the active working page's top-level screen frames (`inspect_document` scoped — **never** read `99 - Archive`).
2. Read the project's active OS design language (`design-languages/*.md` if used) and `MOTION_INTENSITY` dial from `DESIGN_BRIEF.md` (default `4–5` crisp if unset).
3. Auto-plan purposeful, UI-matched motion (never apply one generic `push` to every link!) using the calibration matrix and **4-Question Animation Gate** in `references/motion-recipes.md` §1 & §5 (skip `100+/day` actions, cap at `5–7` highest-leverage moments, **zero `easeIn`/`EaseIn` entrances**, **zero `scale(0)`**, mirror horizontal `push` directions in RTL), then present **one compact Flow + Timeline plan table** and pause for confirmation before mutating:
   - **Interactive Flows (`proto.*`):** Primary entry flow, peer tab switches (`dissolve`, `150–180 ms`), card→detail morphs (`smartAnimate` + OS-matched spring), back navigation (`back`), sheets/overlays (`openOverlay` + `moveIn` / `closeOverlay`), micro-states (`onHover`/`onPress` → `changeTo`, `onDrag`, `afterDelay` splash/toast), and optional variable-mode toggles (`Light`/`Dark` or `Default`/`Reduced`).
   - **Custom Animation Tab Timelines (`motion.*` on `03 - Motion Lab`):** Signature UI moments only (e.g., **non-uniform** Lead/Support/Decoration entrance with *one entrance per container* — no parent+child double stagger, no stagger on high-frequency lists/menus; `motion.fromStates` state morph; gauge/progress fill sweep; subtle gradient shift). Stay **visual-only by default** — attach `motion.audio` only if the user explicitly supplies a sound file.

---

## Step 2 — Create Motion Tokens & Animation Styles (`00 - Design System`)

Using `batch` / `command.batch` (see `references/motion-recipes.md` §2):

1. Create the canonical **`"Motion"` variable collection** with modes `["Default", "Reduced"]`:
   - `number` duration tokens (`timing/navMs`, `timing/sheetMs`, `timing/tapMs`) with `Reduced` set to `0` (or gentle `120 ms` crossfade for sheets).
   - `easing` tokens (`timing/navEase`, `timing/uiEase`) using **camelCase / spring objects** (`{customSpring: ...}`, `"easeOut"`) in `Default` and `"linear"` in `Reduced`.
2. Create reusable **`Motion/*` Animation Styles** (`style.create {type: "animation"}` — e.g., `Motion/EntranceFade`, `Motion/EntranceRise`, `Motion/PopScale`) using **PascalCase** easing enums (`"EaseOut"`, `"SpringQuick"`, `"SpringBouncy"`).

---

## Step 3 — Wire Interactive Flows & Micro-Interactions (`proto.*`, Active Screens Page)

Execute in one batched pass (`batch` / `command.batch`), following `references/motion-recipes.md` §3:

- **Schema rule:** Always put `dest` **inside** `action` (`{action: {type: "navigate", dest: <id>}}` / `{action: {type: "openOverlay", dest: <id>, ...}}`).
- Bind interaction durations and easings to the `"Motion"` variables via `proto.interaction.bind {id, index, field: "duration" | "easing", variable}` so switching `Default` → `Reduced` mode globally respects reduced motion.
- Name the entry flow cleanly via `proto.flow.add` / `proto.flow.rename` (e.g., `"Main User Flow — v2"`) and configure `proto.settings` (`background`, optional `device`, `responsive`).

---

## Step 4 — Build Custom Animation Tab Timelines (`03 - Motion Lab` Page)

Because FigCraft scopes `motion.timeline` to **one timeline per page** and `proto.present` plays `proto.*` transitions rather than the Animation Tab timeline:

1. Create (or reuse) a dedicated **`03 - Motion Lab`** page (`page.add` / `page.rename`) and copy only the target screen(s) or hero state pairs onto it — leaving production screens untouched with zero `t=0` offset collisions.
2. Configure `motion.timeline {page, duration, fps: 60, loop}`.
3. Author custom UI choreography using `references/motion-recipes.md` §4:
   - **`motion.fromStates`** for clean two-state morphs across matched layer names.
   - **`motion.clip` linked to `Motion/*` Animation Styles** for staggered entrances (`0 ms` header → `60 ms` hero → `120 ms+` cards/rows).
   - **Custom `motion.keyframe` + `motion.keyframeEase`** (tagged values `{"Scalar": n}` / `{"Vec2": [x, y]}` / `{"Color": ...}` and **PascalCase** easing) for signature moments (progress/arc fills, badge pops, header parallax, gradient `Stop <n>` shifts).
4. Run `motion.export` (`json`, `css`, `gif`, `mp4`, `webm`, `svg`) or `file.exportPrototypeHtml` **only if the user asks** during this step.

---

## Step 5 — Save & Present in FigCraft

1. Call `file.saveVersion` (`{name: "Prototype & Motion Wired"}`) and `file.save` / `file.saveAs`.
2. Output two concise tables:
   - **Interactive Flows (`proto.*`):** Trigger Layer → Trigger/Action → Destination → Transition / Easing / Bound Token.
   - **Animation Tab Timelines (`03 - Motion Lab`):** Layer / Pair → Clip or Track → Time Span → Ease / Style.
3. Point the user to native FigCraft Presenter (`proto.present` / `proto.preview`) to test clickable flows and to the **Animation Tab** on `03 - Motion Lab` to play/scrub custom timelines (mention `file.exportPrototypeHtml` notes from §0 if they ask for an HTML share). Do **not** start any external browser or local web server.
