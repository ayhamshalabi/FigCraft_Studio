# FigCraft Studio (`figcraft-studio`)

An end-to-end, token-efficient UI/UX design-to-code plugin for **Google Antigravity**, powered by native **[FigCraft](https://github.com/storytold/figcraft)** desktop (`storytold/figcraft`) and its built-in `figcraft-cli mcp` server.

**Version:** `v1.5.0` · [`CHANGELOG.md`](CHANGELOG.md) · [`CONTRIBUTING.md`](CONTRIBUTING.md)

> **Target Clarification:** This plugin targets the standalone, open-source, pure-Rust **FigCraft** desktop application (`storytold/figcraft`) and `figcraft-cli`. It does **not** use Figma's REST API, FigJam, or third-party Figma plugins.

---

## Key Capabilities

- **Live-Window Primary + 1-Shot Visual Self-QA Gate:** Connects directly to your open FigCraft desktop window via `figcraft-window` (`--when-closed headless` fallback when closed), runs an 8-point composite `screenshot` self-QA pass on new `v1` screens **and** `00 - Design System` (catching clipping/padding overflow, horizontal timeline overflow, `layout: "grid"` `rowTracks` gap collapse, duplicate/empty icons & badges, template-label copy leaks, detached tokens/components, label collisions, baseline drift, and dead space), and keeps minor `v1 -> v2` revisions zero-screenshot.
- **Non-Destructive Canvas Versioning:** Enforces `v1 -> v2 -> v3` side-by-side artboard copies, on-canvas changelogs, automatic `99 - Archive` pruning (with a strict read ban on archived nodes), and native `file.saveVersion` milestone snapshots.
- **`00 - Design System` First:** Builds Light/Dark color variables, typography scales, spacing/radius tokens, and reusable components before drawing screens.
- **Zero-Vision JSON Auditing:** Audits fonts (`file.fontReport`), layout/auto-layout health (`design.audit` / `design.assert`), WCAG contrast (`inspect.contrast`), token bindings, and anti-slop craft defects directly from structured JSON.
- **On-Demand Company Design Languages:** Loads Material 3, Apple HIG, Samsung One UI, or Microsoft Fluent 2 presets only when requested—zero context bloat when unused.
- **Two-Chat Design-to-Code Handoff:** Keeps canvas iteration in Chat 1 and exports approved designs + W3C DTCG `tokens.json` + Code Connect mappings into a fresh coding chat (`/figcraft-to-code`) in Chat 2.

---

## Prerequisites

1. **Native FigCraft Desktop (`storytold/figcraft`) & `figcraft-cli`** (verified on `v0.21.0`).
   - Ensure `figcraft-cli` is reachable on your system `PATH` (or run `/figcraft-setup` inside Antigravity for guided cross-OS setup).
2. **Google Antigravity** (workspace or global plugin support).
3. **Optional Live-Window Authorization (Recommended):**
   - Open FigCraft desktop -> **Preferences -> AI agents…** (or the **ArtCraft Launcher** AI-MCP switch on launcher-managed builds).
   - Enable **Let AI agents use this window** and authorize your workspace or agent root folder.
   - If FigCraft is closed (`--when-closed headless`) or the **AI agents** toggle is disabled, `figcraft-window` serves a confined headless session automatically. If **AI agents** is enabled while the open window's authorized folder falls outside your configured automation roots, `figcraft-cli` refuses the call with an error (**no** headless fallback).
4. **Optional Built-In Icon Packs (Recommended):**
   - Open FigCraft desktop's **Icons** tab and click **Download** to install MIT-licensed **Phosphor Icons** and **Bootstrap Icons** (`icons.search` / `icons.insert`). Without them, skills fall back to multi-path inline SVGs (`vector.generate`).

---

## Installation

### Option 1 (Recommended Default): Global Install (Zero Friction)

Install once globally so every project in Antigravity has `figcraft-studio` available automatically — with zero duplicated plugin copies. The bundled rules (`rules/design-standards.md`) are strictly scoped to UI design tasks, `.figcraft` files, and `/design-*` or `/figcraft-*` workflows, so they stay dormant during unrelated coding work.

- **Windows (PowerShell):**
  ```powershell
  git clone https://github.com/ayhamshalabi/FigCraft_Studio.git "$env:USERPROFILE\.gemini\config\plugins\figcraft-studio"
  ```
- **macOS / Linux:**
  ```bash
  git clone https://github.com/ayhamshalabi/FigCraft_Studio.git ~/.gemini/config/plugins/figcraft-studio
  ```
- **Antigravity CLI (when `agy` is installed — verify exact URL syntax for your `agy` version):**
  ```bash
  agy plugin install https://github.com/ayhamshalabi/FigCraft_Studio
  ```

### Option 2 (Isolated Workspace Alternative): Central Clone + One-Command Link Script

If you prefer enabling `figcraft-studio` only in selected repositories without copying the plugin into each project, clone it once anywhere on disk, then run the helper script **from inside the cloned repository root** to link individual projects into `<project>/.agents/plugins/figcraft-studio`:

- **Windows (PowerShell — NTFS Directory Junction, no admin required):**
  ```powershell
  .\scripts\link-project.ps1 C:\Projects\my-app
  # Replace an existing link:
  .\scripts\link-project.ps1 C:\Projects\my-app -Force
  ```
- **macOS / Linux (symlink):**
  ```bash
  ./scripts/link-project.sh /path/to/my-app
  # Replace an existing link:
  ./scripts/link-project.sh --force /path/to/my-app
  ```

*(Neither script will delete a real directory.)*

### Multi-Platform MCP Configuration (Global User Config)

This plugin intentionally ships **without** a plugin-root `mcp_config.json`. Antigravity spawns plugin-bundled MCP servers with `cwd` set to the plugin directory (which would mis-confine relative `"."` roots inside the plugin folder), and `figcraft-cli` requires **existing concrete absolute paths** for `--automation-read-root` and `--automation-write-root` (every configured directory must already exist on disk; `figcraft-cli` does **not** expand `%USERPROFILE%`, `~`, or shell variables).

Instead, run `/figcraft-setup` **once** to register **only bare `figcraft-window`** (with `--when-closed headless`) in your machine-local global `~/.gemini/config/mcp_config.json` (`%USERPROFILE%\.gemini\config\mcp_config.json` on Windows), then **reload MCP Servers** in Antigravity (**Additional Options (...) > MCP Servers**). Keeping a single `figcraft-window` server cuts MCP tool-schema token overhead in half while still automatically falling back to headless mode when FigCraft is closed (`figcraft-headless` remains an optional opt-in).

Portable reference templates (using explicit `<USER_HOME>` and `<PROJECTS_ROOT>` placeholders) are provided under `manifests/`:

- [`manifests/mcp.macos-linux.json`](manifests/mcp.macos-linux.json)
- [`manifests/mcp.windows.json`](manifests/mcp.windows.json)
- [`manifests/platform-matrix.json`](manifests/platform-matrix.json)

---

## Quick Start

1. Open any project in Antigravity and run the one-time setup wizard:
   ```text
   /figcraft-setup
   ```
   This detects your OS and `figcraft-cli` binary, guides `PATH` registration (with explicit approval before any system change), detects your FigCraft agent folder (`Documents/ArtCraft/Agents/FigCraft`), asks for your main projects root folder, writes bare `figcraft-window` (`--when-closed headless`) with concrete absolute roots into your global `~/.gemini/config/mcp_config.json`, and keeps the plugin directory 100% free of personal paths.
2. **Reload MCP Servers** in Antigravity (**Additional Options (...) > MCP Servers**, or restart Antigravity if `PATH` was updated) so `figcraft-window` connects live.
3. Explore visual directions or design your first screens:
   ```text
   /design-explore 3 visual directions for a specialty coffee shop ordering app
   ```
   ```text
   /design-ui Create a mobile budgeting app with a 00 - Design System page using Google Material 3
   ```
4. Run a zero-vision audit before handoff:
   ```text
   /design-audit
   ```

---

## Lifecycle Skills

| Skill | Trigger | Purpose |
| :--- | :--- | :--- |
| `/figcraft-setup` | Setup / Troubleshooting | Cross-OS `figcraft-cli` detection, `PATH` guidance, global `figcraft-window` MCP registration, optional Phosphor/Bootstrap icon setup, and live-window verification. |
| `/figcraft-help` | Manual (`/figcraft-help`) | Read-only quick reference dynamically listing installed commands, design-language guides, steering dials, and core safety habits (`languages` / `dials` filters). |
| `/design-explore` | Manual (`/design-explore`) | Runs a Pre-Brief Web Research Gate, then generates 2–3 distinct A/B visual directions side-by-side before committing to a full build. |
| `/design-ui` | Core UI Design (`/design-ui`) | Pre-Brief Web Research Gate + `DESIGN_BRIEF.md` sign-off on new builds, `text.fit` overflow protection, 1-shot `v1` Visual Self-QA, and non-destructive `v1 -> v2` revisions. |
| `/design-states` | Manual (`/design-states`) | Generates Loading (Skeleton), Empty, Error, and Long-Text Overflow (`text.fit`) state frames beside a target screen with 1-shot composite Self-QA. |
| `/design-rtl` | Manual (`/design-rtl`) | Dormant on LTR prompts; creates mirrored RTL copies with native RTL text direction, logical-property notes, and 1-shot Visual Self-QA. |
| `/design-responsive` | Manual (`/design-responsive`) | Adapts a source screen into Mobile, Tablet, and Desktop variants tagged with `responsive.set` with 1-shot composite Self-QA. |
| `/design-prototype` | Manual (`/design-prototype`) | Wires clickable screen-to-screen flows, `smartAnimate` / spring transitions, overlays, and back actions directly in FigCraft. |
| `/design-audit` | Manual (`/design-audit`) | JSON-first audit (`design.audit`, `design.assert`, `file.fontReport`, `inspect.contrast`) covering tokens, Auto Layout, WCAG contrast, duplicate/fake icons, anti-slop craft, and Platform Fidelity. |
| `/design-tokens-sync` | Manual (`/design-tokens-sync`) | Bidirectional sync between `00 - Design System` variables and W3C DTCG `tokens.json`, CSS, Tailwind v4, Dart, or Uno. |
| `/figcraft-to-code` | Phase 2 (`/figcraft-to-code`) | Fresh-chat handoff exporting approved designs, DTCG tokens, Code Connect mappings, and assets into production code. |

---

## Built-In Company Design Languages (On-Demand Native Platform Guides)

Loaded **only** when explicitly requested so unused specifications consume zero context tokens. Each ~160–190 line guide covers philosophy, app-archetype navigation decision matrix, verified FigCraft 0.21.0 material/geometry recipes (`glass`, `backgroundBlur`, `cornerSmoothing`, `strokeSides`, `arc`, `star`, `layout: "grid"`, `vector.generate`), complete typography & color systems, component blueprints with states (`instanceSwap` icons), and concrete Do vs. Don't pairs:

- **Google Material 3 Expressive (Material You)** — [`design-languages/google-material-3.md`](design-languages/google-material-3.md)
- **Apple Human Interface Guidelines (HIG / Liquid Glass)** — [`design-languages/apple-hig.md`](design-languages/apple-hig.md)
- **Samsung One UI (7 / 8)** — [`design-languages/samsung-one-ui.md`](design-languages/samsung-one-ui.md)
- **Microsoft Fluent 2 (WinUI 3 & Fluent UI React v9)** — [`design-languages/microsoft-fluent-2.md`](design-languages/microsoft-fluent-2.md)

Verified on-demand references (loaded only when needed so unused context stays zero):

- **OS Chrome & Micro-Visualization JSON Recipes** (iOS Dynamic Island, Android punch-hole, Win11 `AppWindowTitleBar`, gradient range bars, `arc` gauges, SVG sparklines, and `text.fit`): [`references/os-chrome-and-viz.md`](references/os-chrome-and-viz.md)
- **Phase 2 Design-to-Code Polish Checklist** (strictly isolated to `/figcraft-to-code` — accessibility, motion performance, mobile-native web, zero CLS, compound components, View Transitions, and i18n): [`references/code-polish-checklist.md`](references/code-polish-checklist.md)

---

## Recommended Two-Chat Token-Saving Workflow

1. **Chat 1 — Iterative Canvas Design (Phase 1):**
   - Run `/design-explore` or `/design-ui` to build `00 - Design System` and iterate `v1 -> v2 -> v3` directly in FigCraft.
   - On new `v1` builds, the agent runs **1 composite Visual Self-QA screenshot** (plus max 1 bounded fix pass) to catch clipping, duplicate icons, or dead space — then minor `v1 -> v2` iterations run with **zero screenshots** inside the live FigCraft desktop window.
   - Add edge states (`/design-states`), responsive variants (`/design-responsive`), prototype links (`/design-prototype`), and run `/design-audit`.
   - Save a named milestone snapshot (`file.saveVersion`) and save the `.figcraft` file.
2. **Chat 2 — Fresh Design-to-Code Handoff (Phase 2):**
   - Open a **brand-new Antigravity chat** (dropping all canvas iteration history from context).
   - Run `/figcraft-to-code` pointing to your approved `.figcraft` file and target stack (React, Tailwind, CSS, Jetpack Compose, SwiftUI, or Flutter).
   - The skill exports W3C DTCG `tokens.json`, Code Connect mappings, and vector/bitmap assets, then implements clean UI code with tactile interaction polish and `prefers-reduced-motion` support.

---

## Credits & Open-Source Attributions

`figcraft-studio` incorporates distilled, adapted UI craft heuristics, anti-slop rules, and Phase 2 interaction engineering principles from free, open-source community projects:

- **Taste Skill, Taste Skill Classics & Unlazy** by Leonxlnx — MIT License
- **Emil Design Engineering (`emilkowalski/skills`)** by Emil Kowalski — MIT License (runtime motion/mobile/CLS rules strictly isolated to Phase 2 `/figcraft-to-code`; static micro-craft & stress fixtures adapted for Phase 1)
- **Impeccable (`pbakaus/impeccable`)** by Paul Bakaus — Apache License 2.0
- **UI Skills (`ibelick/ui-skills` & `ibelick/skills`)** by Julien Thibeaut — MIT License
- **Vercel Labs Web Interface Guidelines & MIT UI Skills (`vercel-labs/web-interface-guidelines`, `composition-patterns`, `react-view-transitions`)** by Vercel Labs — MIT License (strictly isolated to Phase 2 `/figcraft-to-code`)

See [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) for complete license texts, copyright notices, and Apache-2.0 modification notices.

---

## Updating & Uninstalling

- **Update (Option 1 — global install, or Option 2 central clone):** Run `git pull` inside your cloned plugin directory (`~/.gemini/config/plugins/figcraft-studio` or your central `FigCraft_Studio` clone).
- **Uninstall (Option 1):** Delete `~/.gemini/config/plugins/figcraft-studio` (`$env:USERPROFILE\.gemini\config\plugins\figcraft-studio` on Windows), or remove/disable it in Antigravity's Plugins view.
- **Uninstall (Option 2):** Remove the project link (`rmdir C:\Projects\my-app\.agents\plugins\figcraft-studio` for Windows NTFS junctions, or `rm /path/to/my-app/.agents/plugins/figcraft-studio` on macOS/Linux) — your central clone remains intact.
- **Optional MCP cleanup:** Remove the `figcraft-window` entry from `~/.gemini/config/mcp_config.json` and reload MCP Servers.

---

## Troubleshooting

- **`figcraft-cli` not found:** Run `/figcraft-setup` to locate your install directory and add it to `PATH`, then restart Antigravity so MCP servers inherit the updated environment.
- **Unauthorized agent folder / write rejected:** Every folder passed to `--automation-read-root` and `--automation-write-root` in your global `~/.gemini/config/mcp_config.json` must **already exist** on disk as a concrete absolute path (remember `figcraft-cli` does not expand `%USERPROFILE%` or `~`). When **AI agents** is enabled in FigCraft (**Preferences -> AI agents…**), any open window whose authorized folder falls outside those roots returns an error with **no** headless fallback. Re-run `/figcraft-setup` to align your roots and verify your global MCP entry.
- **FigCraft closed or AI agents disabled:** `figcraft-window` serves a confined headless session automatically when FigCraft is closed (`--when-closed headless`) or when the **AI agents** toggle is disabled. Save your `.figcraft` file and open it in FigCraft desktop to inspect visually.
- **Missing OS-locked fonts (`SF Pro`, `Segoe UI Variable`, `SamsungOne`):** Run `/design-audit` (`file.fontReport`) and fall back to FigCraft's bundled OFL fonts (`Inter`, `Roboto`, `Noto Sans`, `Noto Sans Arabic`, `Liberation Mono`). See [`manifests/platform-matrix.json`](manifests/platform-matrix.json).
- **Deterministic cross-machine renders:** Pass `--no-system-fonts` to `figcraft-cli` (or set `FIGCRAFT_NO_SYSTEM_FONTS=1`) so text lays out using FigCraft's built-in fonts only.

---

## Contributing & Changelog

See [`CONTRIBUTING.md`](CONTRIBUTING.md) for contribution guidelines and CI checks, and [`CHANGELOG.md`](CHANGELOG.md) for full release history.

---

## License

MIT License — see [`LICENSE`](LICENSE).
