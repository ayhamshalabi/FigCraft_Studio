# iPadOS Native Platform Spec (FigCraft Edition)

> **On-Demand Reference:** Load **only** when designing tablet / iPadOS screens (`744×1133` mini through `1024×1366` 13" Pro, or `834×1194` 11" default). Adapted from `ehmo/platform-design-skills` (`skills/ipados/`, **MIT License**). Keep iPhone chrome rules in [`design-languages/apple-hig.md`](../../design-languages/apple-hig.md) — **never stretch an iPhone wireframe onto iPad**.

## 1. Adaptive Size Classes & Multitasking
- **Never assume full screen:** Design for **Regular** and **Compact** horizontal size classes (Split View halves, Slide Over `~320pt` compact column, Stage Manager resizable windows, multiple scenes).
- **Support both orientations** (`portrait` and `landscape`) and preserve safe-area margins (`20–24pt` outer gutters).
- **Column-based layouts on Regular width:** Never let readable prose span edge-to-edge on a 13" display — cap text measure (`45–65ch`) and allocate width to master/detail or inspector columns.
- **No stretched iPhone chrome:** Convert compact bottom tab bars to a **floating top capsule tab bar or collapsible leading Sidebar** on Regular width.

## 2. Navigation Topology
- **Two-column Split View:** Collapsible translucent sidebar (`260–320pt`) + primary detail pane.
- **Three-column layout** *(Mail / Notes / Files)*: Sidebar + content list + detail pane (never leave the detail pane awkwardly blank — show a calm summary or prompt).
- **Unified top toolbar** for view switching and primary actions; preserve visible hierarchy and active selection state so users navigate by *recognition*, not recall.

## 3. Pointer, Trackpad, Keyboard & Apple Pencil
- **Minimum touch target:** `44×44pt` (with hover highlight/lift affordances documented for `/design-prototype` & Phase 2 — never rely on hover alone!).
- **Context menus & Drag-and-Drop:** Show right-click/long-press menu patterns and multi-item inter-app drag affordances where content moves between lists/windows.
- **Hardware keyboard discoverability:** Support standard `Cmd+N` (New), `Cmd+F` (Find), `Cmd+S` (Save), `Cmd+Z` / `Cmd+Shift+Z` (Undo/Redo), `Cmd+W` (Close), `Cmd+,` (Settings), arrow navigation, and `Tab` focus order — never override system shortcuts.
- **Apple Pencil (creative/notes apps):** Leave Scribble-friendly inputs and non-crowded tool palettes for double-tap tool switching.

## 4. Accessibility & FigCraft Mapping
- **VoiceOver & Split View:** Separate focus contexts cleanly across split panes; support Dynamic Type (incl. Accessibility sizes), Bold Text, and Increase Contrast.
- **External display:** Extend workspace content instead of duplicating/mirroring when designing presentation or pro apps.
- **Font Rule:** `SF Pro` when installed; `Inter` strictly as a missing-OS-font fallback (never a custom default).
- **FigCraft `0.21.0` notes:** Use `responsive.set {viewport: "tablet", group: "<Name>"}`, `layout: "horizontal"` / `"grid"` with explicit `rowTracks`, and `effect.add {type: "glass"}` or `backgroundBlur` on the floating sidebar/toolbar only (never glass-on-glass).

## 5. iPadOS Anti-Patterns
- Scaling up an iPhone UI with oversized buttons or a bottom tab bar stretched across `1024–1366pt`.
- Hover-only controls with no touch/VoiceOver equivalent.
- Empty blank detail pane on launch in Split View.
- Fixed full-screen assumptions that break inside Split View, Slide Over, or Stage Manager.
