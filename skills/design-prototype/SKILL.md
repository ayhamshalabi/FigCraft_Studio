---
name: design-prototype
description: >-
  Manual trigger only (/design-prototype). Wires screen-to-screen interactive
  prototype links, transitions, overlays, flows, and back actions directly
  inside FigCraft. Invoke only when the user explicitly runs /design-prototype
  or asks to connect screens into a clickable prototype; do not auto-trigger on
  static layout edits or code generation.
---

# Design Prototype (`/design-prototype`)

Connect approved FigCraft screens into an interactive clickable flow using FigCraft's native prototype engine commands—zero external web server or preview panel required.

---

## Step 1 — Inventory Screens & Confirm Flow Map

1. Inspect the active page's top-level screen frames (`inspect_document` scoped to the active page, **never** reading `99 - Archive`).
2. Confirm the starting screen and target navigation map with the user (or follow the user's explicit flow list):
   - Primary entry screen -> flow starting point (`proto.flow.add` or first `proto.interaction.add` automatically starts a flow).
   - Navigation bar / tab bar items -> `navigate` between peer top-level screens (`preserveScroll` where appropriate).
   - List items / primary cards -> `navigate` to detail screens (`push` or `slideIn` transition).
   - Back buttons / cancel links -> `back` action (`slideOut` or `moveOut` transition).
   - Modal sheets / dialogs / menus -> `openOverlay` (`close_on_outside: true`, optional `anchor: "triggerOutside"` for popovers) paired with `closeOverlay` on dismiss buttons.

---

## Step 2 — Wire Prototype Interactions (Batched)

Use `batch` / `command.batch` with verified FigCraft prototype commands:

- **Screen Navigation:** `proto.interaction.add` with `{id: <trigger_node_id>, trigger: {type: "onClick"}, action: {type: "navigate"}, dest: <target_screen_id>, transition: {type: "push", direction: "left"}, durationMs: 260, easing: "easeOut"}` (or `{type: "smartAnimate"}` with native spring easings `"gentle"`, `"quick"`, `"bouncy"`, or `{customSpring: {mass, stiffness, damping}}` for matched-layer state/card morphs).
- **Back Navigation:** `proto.interaction.add` with `{id: <back_btn_id>, trigger: {type: "onClick"}, action: {type: "back"}, transition: {type: "push", direction: "right"}, durationMs: 240, easing: "easeOut"}`.
- **Overlays / Sheets:** `proto.interaction.add` with `{id: <trigger_id>, trigger: {type: "onClick"}, action: {type: "openOverlay", position: "bottomCenter", close_on_outside: true}, dest: <sheet_frame_id>, transition: {type: "moveIn", direction: "top"}, durationMs: 260, easing: "easeOut"}`.
- **Tab Bar & Instant Switches:** Use `transition: {type: "dissolve"}` (`150–180ms`) or `{type: "instant"}` for rapid bottom-bar tab switches so switching tabs feels crisp and responsive.
- **Named Flow:** Label the prototype flow clearly with `proto.flow.add` / `proto.flow.rename` (e.g., `"Main User Flow — v2"`).
- **Variable-Driven States (Optional):** Use `{type: "setVariable", variable, value | expression}` or `{type: "setVariableMode", collection, mode}` actions when wiring Light/Dark theme toggles or interactive counter controls inside the prototype.

---

## Step 3 — Save & Present in FigCraft

1. Call `file.saveVersion` (`{name: "Prototype Wired"}`) and `file.save` / `file.saveAs`.
2. Summarize the wired flow table (Trigger Layer -> Action -> Destination Screen -> Transition).
3. Tell the user they can preview the clickable prototype natively inside FigCraft (via `proto.present` or `proto.preview` if they want you to launch FigCraft's built-in presenter). Do **not** start any external browser or local web server.
