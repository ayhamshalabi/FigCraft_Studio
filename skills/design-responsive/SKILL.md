---
name: design-responsive
description: >-
  Manual trigger only (/design-responsive). Adapts a source FigCraft screen into
  coherent Mobile, Tablet, and Desktop responsive breakpoint variants and tags
  them with FigCraft's native responsive.set metadata. Invoke only when the user
  explicitly runs /design-responsive or asks to create multi-breakpoint screen
  variants; do not auto-trigger on single-viewport edits.
---

# Design Responsive (`/design-responsive`)

Adapt an existing FigCraft screen across **Mobile**, **Tablet**, and **Desktop** breakpoints in a single non-destructive pass, tagged with FigCraft's native responsive metadata (`responsive.set`).

---

## Step 1 — Confirm Source Screen & Target Breakpoints

1. Identify the source screen frame (e.g., `v2 / Dashboard`) and inspect only that frame (`get_node`).
2. Confirm which breakpoints to generate (default: all missing members of the trio):
   - **Mobile (`mobile`):** `402 x 874` iOS 27 / `412 x 915` Android 17 (4 columns, `16px` margins, `16px` gutter, `>= 44–48px` touch targets).
   - **Tablet (`tablet`):** `834 x 1194` (8 columns, `24px` margins, `20–24px` gutter).
   - **Desktop (`desktop`):** `1440 x 900` (12 columns, `24–32px` margins, `24px` gutter).
3. If a company preset from `design-languages/*.md` is active, honor its exact breakpoint widths and navigation adaptation rules. Load [`references/impeccable-craft.md`](../../references/impeccable-craft.md) (§8 Native Platform Craft & Cross-Device Adaptation) on demand for idiom translation (iOS ↔ Android), tablet Split View / multi-window size classes, foldables, print, and email constraints. When targeting a specific non-phone surface, also load only the matching file under `references/platform-specs/` (`ipados.md`, `macos.md`, `watchos.md`, `visionos.md`, `tvos.md`, or `web-wcag.md`).

---

## Step 2 — Non-Destructive Breakpoint Generation (Batched)

1. Never overwrite the source frame. Duplicate it into sibling artboards (`frame.addBeside` / `edit.duplicate`) named clearly:
   - `<Group> / Mobile (402)`
   - `<Group> / Tablet (834)`
   - `<Group> / Desktop (1440)`
2. Place a compact on-canvas responsive note above the row listing the breakpoint group name, grid specs, and structural adaptations.
3. Apply layout adaptations in **one batched pass** (`batch` / `command.batch`):
   - **Navigation Transformation:**
     - Mobile: Bottom Navigation Bar / Tab Bar + compact Top App Bar.
     - Tablet: Left Navigation Rail (`72–80px`) or collapsible drawer + split pane where appropriate.
     - Desktop: Persistent Left Sidebar (`240–260px`) or unified top horizontal navbar + multi-column workspace.
   - **Content & Grid Reflow:**
     - Reflow multi-column desktop grids cleanly into 2-column tablet grids and single-column vertical mobile stacks using Auto Layout (`layout.add`).
     - Convert wide desktop data tables into structured summary list rows or horizontally scrollable pinned-first-column layouts on Mobile (never shrink desktop table text below `12px`).
     - Preserve `00 - Design System` variable bindings (`{$var: ...}` / `variable.bind` on every fill, stroke, text color, gradient stop, and icon vector — zero raw hex), active `"Color"` mode overrides (`variable.setMode`), and component instances across all breakpoints; enforce the Shape Consistency Lock and strict Font Rule (never default to `Inter`).

---

## Step 3 — Tag Native Responsive Metadata & Save

1. Tag every frame in the breakpoint group with FigCraft's verified `responsive.set` command:
   - `responsive.set {ids: [<mobile_id>], viewport: "mobile", group: "<ScreenGroup>"}`
   - `responsive.set {ids: [<tablet_id>], viewport: "tablet", group: "<ScreenGroup>"}`
   - `responsive.set {ids: [<desktop_id>], viewport: "desktop", group: "<ScreenGroup>"}`
2. Verify registration via `responsive.list`.
3. Run a scoped `design.audit` on the new breakpoint frames (both `Light` and `Dark` modes) plus `design.assert {ids: [<breakpoint_ids>], rules: ["token.hardcoded-color"], failOn: "low"}` (0 findings), then execute **1 single composite `screenshot` Visual Self-QA pass** across the Mobile / Tablet / Desktop row to verify clean grid reflow, zero clipped text, and no dead desktop whitespace (applying at most 1 bounded fix pass if needed). Save (`file.saveVersion` + `file.save`) and report the tagged frame IDs. (Skip screenshots on minor follow-up tweaks.)
