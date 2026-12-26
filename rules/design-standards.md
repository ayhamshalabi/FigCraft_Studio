# FigCraft Studio — Global Design Standards

> **Activation Scope:** Applies **strictly** to UI/UX tasks, `.figcraft` documents, and `/design-*` or `/figcraft-*` workflows in native FigCraft (`storytold/figcraft`) via `figcraft-window` (`--when-closed headless` handles closed-app fallback). **Completely dormant** during unrelated coding, debugging, DevOps, data, or backend tasks.

## Hard Invariants

- **Pre-Flight MCP Connection Guard:** Before any FigCraft MCP call, verify `figcraft-window` is connected; stop immediately and direct the user to `/figcraft-setup` if unavailable or on an `automation-root` mismatch.
- **Non-Destructive Versioning:** Duplicate `v1` -> `v2` before any mutation (prior versions untouched), add an on-canvas changelog note above the new artboard, and call `file.saveVersion` before major layout pivots.
- **`99 - Archive` Pruning:** Keep only the 2–3 newest versions on the active page; move older ones to `99 - Archive`; **never** read, traverse, audit, or inspect `99 - Archive` unless explicitly asked.
- **`00 - Design System` First:** Create/verify `00 - Design System` before app screens; load `design-languages/*.md` presets on demand only when requested.
- **Zero Hardcoded Hex & Dual-Mode Color Binding:** Bind every fill, stroke, text color, paint style, gradient stop, and `icons.insert` child `VECTOR` to canonical `"Color"` variables with exact Title Case modes `["Light", "Dark"]` (incl. `ink/onAccent` and derived `{alpha}` scrims); confirm `token.hardcoded-color` (`failOn: "low"`) returns `0` and `color.contrast` passes in both modes.
- **Batched Mutations, Save & Scoped Reads:** Use `batch` / `command.batch`, call `file.saveVersion` before pivots and `file.save` / `file.saveAs` on completion, read targeted subtrees only (`get_node`, avoiding >10 KiB dumps), and cap fixes at 1 bounded batched pass.
- **`1-Shot Mandatory Visual Self-QA Gate`:** On new `v1` builds or major layout pivots only, run dual-mode `design.assert` + 1-shot composite `screenshot` (plus `00 - Design System`), toggle Dark mode to verify and restore the default mode before saving, inspect against the **8-Point Visual QA Checklist**, and run at most 1 bounded fix pass; on minor `v1 -> v2` revisions, keep **zero unsolicited screenshots** unless the user explicitly asks.
- **Business-Type Matching:** Keep cafes, restaurants, shops, hospitality, clinics, and physical services calm, flat, and grounded; reserve dark glass/neon/heavy dark backdrops strictly for software, dev tools, creative pro tools, or gaming unless requested.
- **Platform-First IA & Shape Consistency Lock:** Never copy one wireframe skeleton across multiple operating systems; commit to one documented corner-radius scale per project.
- **UI Craft, Naming, Copy & Auto Layout:** Use realistic plain-language domain copy only (zero Lorem Ipsum, template-label leaks, or AI buzzwords), semantic layer naming, Auto Layout / explicit `grid` `rowTracks` on structural containers, distinct multi-path icons (`instanceSwap` on nav items), and domain micro-visualizations.
- **Font Rule:** **Never default to `Inter`** (`Inter Tight`, `Inter Display` included). Use `Inter` **only** when the user explicitly requests it or strictly as a missing-OS-font fallback (`SF Pro`, `Segoe UI Variable`, `SamsungOne`). Explicit company design-language specs (`design-languages/*.md`) and user-requested fonts always win; follow `references/taste-craft.md` and `references/impeccable-craft.md` for expressive pairings and banned training-data defaults.

## Full Procedures & References

Load full procedures, FigCraft `0.21.0` binding syntax, OS chrome/micro-viz snippets, craft/taste/impeccable/microcraft/copy/QA playbooks, SVG illustration specs, state-machine & motion recipes, extended platform/WCAG 2.2 guides, and the **8-Point Visual QA Checklist** on demand from `/design-ui`, `/design-explore`, `/design-audit`, `/design-states`, `/design-prototype`, `references/{os-chrome-and-viz,taste-craft,impeccable-craft,visual-microcraft,copy-and-qa,illustration-styles,state-machines,motion-recipes}.md`, and `references/platform-specs/`.
