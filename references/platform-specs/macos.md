# macOS Native Platform Spec (FigCraft Edition)

> **On-Demand Reference:** Load **only** when designing native macOS desktop screens (`1280×800` or `1440×900` typical). Adapted from `ehmo/platform-design-skills` (`skills/macos/`, **MIT License**). Pairs with [`design-languages/apple-hig.md`](../../design-languages/apple-hig.md).

## 1. Windows, Title Bar & Traffic Lights
- **Standard window chrome:** Unified `52pt` translucent title bar + toolbar with leading **traffic lights** (`#FF5F57`, `#FEBC2E`, `#28C840`, `12px` circles, `8px` gap — **never hide, recolor, or reposition** them; never leak Windows caption buttons!).
- **Document identity:** Title bar shows document name, optional proxy icon, and edited state; design resizable layouts with sensible minimum sizes, multiple simultaneous windows, and native fullscreen / Split View support.
- **Persistent state:** Assume window size, position, and sidebar collapse state persist across launches.

## 2. Menu Bar, Toolbars & Sidebars
- **Menu bar completeness (app architecture note):** Every major action stays reachable via standard menus (`App`, `File`, `Edit`, `View`, `Window`, `Help`) with stable names and standard `Cmd` shortcuts (`Cmd+N/O/W/S/P/Z/X/C/V/A/F/G/H/Q/M`, `Cmd+,` Settings, `Cmd+Shift+S` Save As, `Cmd+Ctrl+F` Fullscreen).
- **Toolbars:** Prefer unified title bar + toolbar with icon + optional short text label, **segmented control** for view switching, and **trailing Search field**; allow customizable items in pro apps.
- **Sidebars:** Leading-edge collapsible **Source List** (`220–260pt` vibrant material), outline hierarchies, drag-to-reorder affordances, and restrained badge counts — crisp `0.5–1px` vertical pane separator (`separator` token).

## 3. Density, Controls & Desktop Ergonomics
- **Pointer-sized precision:** Compact `22–28pt` standard pointer hit targets (larger touch-like padding only in hero marketing or relaxed media apps); crisp `20pt` pane insets; fill the viewport with **zero dead bottom/right voids**.
- **Keyboard-first flows:** Visible focus rings, full `Tab` / arrow navigation, `Esc` dismisses sheets/popovers, `Enter` confirms default button (rightmost in macOS sheets/alerts — Cancel on its left).
- **Context menus:** Assume right-click context menus exist on interactive rows/items; never make right-click the *only* discovery path.

## 4. Accessibility & FigCraft Mapping
- **Font Rule:** `SF Pro` / `SF Mono` when installed; `Inter` / `Liberation Mono` strictly as missing-OS-font fallbacks (never default to `Inter` in custom designs).
- **Vibrancy & Contrast:** Bind sidebar vibrancy, pane separators, and text to canonical `"Color"` `["Light", "Dark"]` variables; verify `>= 4.5:1` contrast in both modes, Reduced Transparency, and Increased Contrast.
- **FigCraft `0.21.0` notes:** Tag desktop breakpoint with `responsive.set {viewport: "desktop", group: "<Name>"}`; apply `backgroundBlur` / `glass` on the sidebar/unified toolbar only (keep content pane opaque and calm).

## 5. macOS Anti-Patterns
- Missing or misplaced traffic lights, or leaking Windows Minimize/Maximize/Close buttons.
- Ported mobile hamburger menus, oversized `56pt` pill tab bars, or bottom navigation bars on desktop.
- Dead empty voids (`>25%`) on `1440×900` frames.
- Modal alerts used for non-critical feedback or overriding standard `Cmd` shortcuts.
