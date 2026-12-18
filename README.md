# FigCraft Studio (`figcraft-studio`)

An end-to-end, token-efficient UI/UX design-to-code plugin for **Google Antigravity**, powered by native **[FigCraft](https://github.com/storytold/figcraft)** desktop (`storytold/figcraft`) and its built-in `figcraft-cli mcp` server.

> **Target Clarification:** This plugin targets the standalone, open-source, pure-Rust **FigCraft** desktop application (`storytold/figcraft`) and `figcraft-cli`. It does **not** use Figma's REST API, FigJam, or third-party Figma plugins.

---

## Key Capabilities

- **Live-Window Primary + Confined Headless Fallback:** Connects directly to your open FigCraft desktop window via `figcraft-window` so your eyes replace expensive vision/PNG verification loops, while `--when-closed headless` seamlessly falls back to an isolated headless session when FigCraft is closed.
- **Non-Destructive Canvas Versioning:** Enforces `v1 -> v2 -> v3` side-by-side artboard copies, on-canvas changelogs, automatic `99 - Archive` pruning (with a strict read ban on archived nodes), and native `file.saveVersion` milestone snapshots.
- **`00 - Design System` First:** Builds Light/Dark color variables, typography scales, spacing/radius tokens, and reusable components before drawing screens.
- **Zero-Vision JSON Auditing:** Audits fonts (`file.fontReport`), layout/auto-layout health (`design.audit`), WCAG contrast (`inspect.contrast`), token bindings, and anti-slop craft defects directly from structured JSON.
- **On-Demand Company Design Languages:** Loads Material 3, Apple HIG, Samsung One UI, Microsoft Fluent 2, or IBM Carbon presets only when requested—zero context bloat when unused.
- **Two-Chat Design-to-Code Handoff:** Keeps canvas iteration in Chat 1 and exports approved designs + W3C DTCG `tokens.json` + Code Connect mappings into a fresh coding chat (`/figcraft-to-code`) in Chat 2.

---

## Prerequisites

1. **Native FigCraft Desktop (`storytold/figcraft`) & `figcraft-cli`** (verified on `v0.21.0`).
   - Ensure `figcraft-cli` is reachable on your system `PATH` (or run `/figcraft-setup` inside Antigravity for guided cross-OS setup).
2. **Google Antigravity** (workspace or global plugin support).
3. **Optional Live-Window Authorization (Recommended):**
   - Open FigCraft desktop -> **Preferences -> AI agents…** (or the **ArtCraft Launcher** AI-MCP switch on launcher-managed builds).
   - Enable **Let AI agents use this window** and authorize your workspace or agent root folder.
   - If the window is closed or live-window authorization is unavailable on your build, `figcraft-window` automatically uses `--when-closed headless` confined to your automation roots.

---

## Installation

### Option 1: One-Command Remote Install (Antigravity CLI)

```bash
agy plugin install https://github.com/<owner>/figcraft-studio
```

### Option 2: Workspace-Scoped or Global Manual Install

Clone directly into your workspace's `.agents/plugins/` directory (recommended for project-scoped token efficiency):

```bash
git clone https://github.com/<owner>/figcraft-studio.git .agents/plugins/figcraft-studio
```

Or install globally for all workspaces:

- **macOS / Linux:** `git clone https://github.com/<owner>/figcraft-studio.git ~/.gemini/config/plugins/figcraft-studio`
- **Windows (PowerShell):** `git clone https://github.com/<owner>/figcraft-studio.git "$env:USERPROFILE\.gemini\config\plugins\figcraft-studio"`

### Multi-Platform MCP Templates

The default [`mcp_config.json`](mcp_config.json) is portable across Windows, macOS, and Linux when `figcraft-cli` is on `PATH` and scopes automation roots to the workspace (`.`). If you prefer an OS-specific template pointed at your dedicated FigCraft agent root folder, see:

- [`manifests/mcp.macos-linux.json`](manifests/mcp.macos-linux.json)
- [`manifests/mcp.windows.json`](manifests/mcp.windows.json)
- [`manifests/platform-matrix.json`](manifests/platform-matrix.json)

---

## Quick Start

1. Open your project in Antigravity and run:
   ```text
   /figcraft-setup
   ```
   This detects your OS and `figcraft-cli` binary, guides `PATH` registration (with explicit approval before any system change), verifies `mcp_config.json`, and tests MCP connectivity.
2. Explore visual directions or design your first screens:
   ```text
   /design-explore 3 visual directions for a specialty coffee shop ordering app
   ```
   ```text
   /design-ui Create a mobile budgeting app with a 00 - Design System page using Google Material 3
   ```
3. Run a zero-vision audit before handoff:
   ```text
   /design-audit
   ```

---

## Lifecycle Skills

| Skill | Trigger | Purpose |
| :--- | :--- | :--- |
| `/figcraft-setup` | Setup / Troubleshooting | Cross-OS `figcraft-cli` detection, `PATH` guidance, MCP config verification, and live-window checklist. |
| `/design-explore` | Manual (`/design-explore`) | Generates 2–3 distinct A/B visual directions side-by-side before committing to a full build. |
| `/design-ui` | Core UI Design (`/design-ui`) | Iterative screen creation and non-destructive `v1 -> v2` revisions backed by `00 - Design System`. |
| `/design-states` | Manual (`/design-states`) | Generates Loading (Skeleton), Empty, Error, and Long-Text Overflow state frames beside a target screen. |
| `/design-rtl` | Manual (`/design-rtl`) | Dormant on LTR prompts; creates mirrored RTL copies with native RTL text direction and logical-property notes. |
| `/design-responsive` | Manual (`/design-responsive`) | Adapts a source screen into Mobile, Tablet, and Desktop variants tagged with `responsive.set`. |
| `/design-prototype` | Manual (`/design-prototype`) | Wires clickable screen-to-screen flows, transitions, overlays, and back actions directly in FigCraft. |
| `/design-audit` | Manual (`/design-audit`) | Zero-vision-token JSON audit covering fonts, layers, token bindings, Auto Layout, WCAG contrast, and anti-slop craft. |
| `/design-tokens-sync` | Manual (`/design-tokens-sync`) | Bidirectional sync between `00 - Design System` variables and W3C DTCG `tokens.json`, CSS, Tailwind v4, Dart, or Uno. |
| `/figcraft-to-code` | Phase 2 (`/figcraft-to-code`) | Fresh-chat handoff exporting approved designs, DTCG tokens, Code Connect mappings, and assets into production code. |

---

## Built-In Company Design Languages (On-Demand)

Loaded **only** when explicitly requested so unused specifications consume zero context tokens:

- **Google Material 3 (Material You)** — [`design-languages/google-material-3.md`](design-languages/google-material-3.md)
- **Apple Human Interface Guidelines (HIG)** — [`design-languages/apple-hig.md`](design-languages/apple-hig.md)
- **Samsung One UI** — [`design-languages/samsung-one-ui.md`](design-languages/samsung-one-ui.md)
- **Microsoft Fluent 2 (WinUI 3 & Fluent UI React v9)** — [`design-languages/microsoft-fluent-2.md`](design-languages/microsoft-fluent-2.md)
- **IBM Carbon Design System (v11)** — [`design-languages/ibm-carbon.md`](design-languages/ibm-carbon.md)

---

## Recommended Two-Chat Token-Saving Workflow

1. **Chat 1 — Iterative Canvas Design (Phase 1):**
   - Run `/design-explore` or `/design-ui` to build `00 - Design System` and iterate `v1 -> v2 -> v3` directly in FigCraft.
   - Inspect changes visually inside the native FigCraft desktop window (no expensive PNG render loops).
   - Add edge states (`/design-states`), responsive variants (`/design-responsive`), prototype links (`/design-prototype`), and run `/design-audit`.
   - Save a named milestone snapshot (`file.saveVersion`) and save the `.figcraft` file.
2. **Chat 2 — Fresh Design-to-Code Handoff (Phase 2):**
   - Open a **brand-new Antigravity chat** (dropping all canvas iteration history from context).
   - Run `/figcraft-to-code` pointing to your approved `.figcraft` file and target stack (React, Tailwind, CSS, Jetpack Compose, SwiftUI, or Flutter).
   - The skill exports W3C DTCG `tokens.json`, Code Connect mappings, and vector/bitmap assets, then implements clean UI code with tactile interaction polish and `prefers-reduced-motion` support.

---

## Credits & Open-Source Attributions

`figcraft-studio` incorporates distilled, adapted UI craft heuristics, anti-slop rules, and Phase 2 interaction engineering principles from free, open-source community projects:

- **Taste Skill & Taste Skill Classics** by Leonxlnx — MIT License
- **Emil Design Engineering (`emilkowalski/skills`)** by Emil Kowalski — MIT License (strictly isolated to Phase 2 `/figcraft-to-code`)
- **Impeccable (`pbakaus/impeccable`)** by Paul Bakaus — Apache License 2.0

See [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) for complete license texts, copyright notices, and Apache-2.0 modification notices.

---

## Troubleshooting

- **`figcraft-cli` not found:** Run `/figcraft-setup` to locate your install directory and add it to `PATH`, then restart Antigravity so MCP servers inherit the updated environment.
- **Unauthorized agent folder / write rejected:** Confirm your working directory or agent root matches both `--automation-read-root` and `--automation-write-root` in `mcp_config.json` and is authorized in FigCraft's AI agents settings.
- **Live window not responding (or ArtCraft Launcher build without AI agents toggle):** `figcraft-window` automatically falls back to `--when-closed headless`, or you can target `figcraft-headless` directly. Save your `.figcraft` file and open it in FigCraft desktop to inspect visually.
- **Missing OS-locked fonts (`SF Pro`, `Segoe UI Variable`, `SamsungOne`):** Run `/design-audit` (`file.fontReport`) and fall back to FigCraft's bundled OFL fonts (`Inter`, `Roboto`, `Noto Sans`, `Noto Sans Arabic`, `Liberation Mono`). See [`manifests/platform-matrix.json`](manifests/platform-matrix.json).

---

## License

MIT License — see [`LICENSE`](LICENSE).
