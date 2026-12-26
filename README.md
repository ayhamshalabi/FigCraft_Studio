# FigCraft Studio

**Turn your AI coding agent into a disciplined UI/UX designer — right inside native [FigCraft](https://github.com/storytold/figcraft).**

Most AI-generated UIs look the same: random colors, cramped spacing, generic layouts, ugly improvised phone status bars, and overwrites that destroy your previous draft. **FigCraft Studio** fixes that. It gives your AI agent a real design workflow: reusable design systems, authentic OS chrome, non-destructive `v1 -> v2` revisions, automated quality checks, and a clean handoff to production code.

> **Version:** `v2.0.0` · [`CHANGELOG.md`](CHANGELOG.md) · [`LICENSE`](LICENSE)  
> **Note:** Built for the free, open-source **[FigCraft](https://github.com/storytold/figcraft)** desktop app (`storytold/figcraft`) and its built-in `figcraft-cli` — **not** Figma's REST API, FigJam, or third-party Figma plugins.

---

## Why You Need It

| Without FigCraft Studio | With FigCraft Studio |
| --- | --- |
| Generic "AI slop" cards, purple glows, and Lorem Ipsum | Calm, business-appropriate styling, real copy, and crisp anti-slop craft |
| Overwrites your design when you ask for a small tweak | Duplicates `v1 -> v2 -> v3` side-by-side with an on-canvas changelog note |
| Hardcoded colors that break in Dark Mode | `00 - Design System` first with bound `Light` / `Dark` variables |
| Ugly, off-center, improvised iOS & Android status bars | Two exact, reusable components: **iOS (Dynamic Island)** & **Stock Android** |
| Burns context tokens on screenshots and giant rules | ~1,032-token always-on rule file, dormant in non-UI chats, JSON-first audits |
| Mixes messy design iteration with app code | Clean **two-chat workflow**: design in Chat 1, export tokens & code in Chat 2 |

---

## What It Does (In Plain English)

1. **Builds a real design system first** — Creates a `00 - Design System` page with `Light`/`Dark` color tokens, typography styles, spacing/radius rules, and reusable components before drawing screens.
2. **Never ruins a good draft** — Every revision copies `v1 -> v2` beside the original, adds a changelog note, and tucks old drafts into `99 - Archive`.
3. **Gets native OS details right** — Ships on-demand guides for **Apple HIG**, **Google Material 3**, **Samsung One UI**, and **Microsoft Fluent 2**, plus exact canonical **iOS** and **Stock Android** status bar components.
4. **Checks its own work** — Runs programmatic token/contrast/layout checks (`design.audit`, `design.assert`, `file.fontReport`) plus a single **8-point visual self-QA check** on new `v1` builds — keeping minor edits fast and screenshot-free.
5. **Stays out of your way** — Completely dormant when you are debugging, writing backend code, or doing DevOps.
6. **Hands off clean code** — Opens cleanly in a fresh chat (`/figcraft-to-code`) to export W3C DTCG `tokens.json`, assets, and polished code (React, Tailwind, CSS, Jetpack Compose, SwiftUI, or Flutter).

---

## Before You Start

1. **Install [FigCraft](https://github.com/storytold/figcraft) desktop** (verified on `v0.21.0`) and make sure `figcraft-cli` is on your `PATH`.
2. **Enable Live Window (recommended):** Open FigCraft → **Preferences → AI agents…** → turn on **Let AI agents use this window** and authorize your workspace folder. *(If FigCraft is closed, `--when-closed headless` handles headless mode automatically.)*
3. **Icons ready offline (no extra download needed):** FigCraft Studio bundles **4 free MIT/ISC icon packs** offline inside `assets/icons/` (**Phosphor Icons**, **Tabler Icons**, **Lucide**, and **Hugeicons Free** *Stroke Rounded*). Downloading **Phosphor Icons** or **Bootstrap Icons** in FigCraft's **Icons** tab is completely optional (handy if you also want visual drag-and-drop browsing).

---

## Global Installation (Any AI Agent App)

Install once globally so FigCraft Studio is ready across all your projects. It uses open **`SKILL.md` agent skills** + the standard **`stdio` MCP protocol** (`figcraft-cli mcp`), so it works in Google Antigravity, Claude Code, OpenAI Codex CLI, Gemini CLI, and other MCP-capable agents.

> **Important for MCP paths:** `figcraft-cli` requires **existing, concrete absolute paths** for `--automation-read-root` and `--automation-write-root` — it does **not** expand `~`, `%USERPROFILE%`, or shell variables. Replace `<USER_HOME>` and `<PROJECTS_ROOT>` with your real directories (see [`manifests/mcp.windows.json`](manifests/mcp.windows.json) and [`manifests/mcp.macos-linux.json`](manifests/mcp.macos-linux.json)).

### 1. Google Antigravity (Recommended Native Plugin)

Clone directly into your global Antigravity plugins folder:

- **Windows (PowerShell):**
  ```powershell
  git clone https://github.com/ayhamshalabi/FigCraft_Studio.git "$env:USERPROFILE\.gemini\config\plugins\figcraft-studio"
  ```
- **macOS / Linux:**
  ```bash
  git clone https://github.com/ayhamshalabi/FigCraft_Studio.git ~/.gemini/config/plugins/figcraft-studio
  ```
- **Or via `agy` CLI** *(verify exact syntax for your installed `agy` version)*:
  ```bash
  agy plugin install https://github.com/ayhamshalabi/FigCraft_Studio
  ```

Then run **`/figcraft-setup`** in Antigravity to register `figcraft-window` in your global `~/.gemini/config/mcp_config.json` and **reload MCP Servers**.

---

### 2. Claude Code

1. Clone the repository globally (keeping `design-languages/`, `references/`, `rules/`, `assets/`, and `scripts/` together so relative links and offline tools work):
   ```bash
   git clone https://github.com/ayhamshalabi/FigCraft_Studio.git ~/FigCraft_Studio
   ```
2. Link (or copy) the 11 skill folders into Claude Code's global skills folder (`~/.claude/skills/`):
   - **macOS / Linux:**
     ```bash
     mkdir -p ~/.claude/skills && ln -s ~/FigCraft_Studio/skills/* ~/.claude/skills/
     ```
   - **Windows (PowerShell):**
     ```powershell
     git clone https://github.com/ayhamshalabi/FigCraft_Studio.git "$env:USERPROFILE\FigCraft_Studio"
     New-Item -ItemType Directory -Force "$env:USERPROFILE\.claude\skills" | Out-Null
     Get-ChildItem "$env:USERPROFILE\FigCraft_Studio\skills" -Directory | ForEach-Object { Copy-Item $_.FullName "$env:USERPROFILE\.claude\skills\$($_.Name)" -Recurse -Force }
     ```
3. Register `figcraft-cli mcp` globally (replace `<USER_HOME>` and `<PROJECTS_ROOT>` with absolute paths):
   ```bash
   claude mcp add --scope user figcraft-window -- figcraft-cli mcp \
     --automation-read-root "<USER_HOME>/Documents/ArtCraft/Agents/FigCraft" \
     --automation-write-root "<USER_HOME>/Documents/ArtCraft/Agents/FigCraft" \
     --automation-read-root "<PROJECTS_ROOT>" \
     --automation-write-root "<PROJECTS_ROOT>" \
     --when-closed headless --timeout 300
   ```
4. *(Tip)* Add a 1-line pointer in `~/.claude/CLAUDE.md` telling Claude where `~/FigCraft_Studio` lives so skills can read `rules/design-standards.md`, `design-languages/`, `references/`, `assets/`, and `scripts/` on demand.

---

### 3. OpenAI Codex CLI

1. Clone the repository globally and link (or copy) the skills into `~/.codex/skills/`:
   - **macOS / Linux:**
     ```bash
     git clone https://github.com/ayhamshalabi/FigCraft_Studio.git ~/FigCraft_Studio
     mkdir -p ~/.codex/skills && ln -s ~/FigCraft_Studio/skills/* ~/.codex/skills/
     ```
   - **Windows (PowerShell):**
     ```powershell
     git clone https://github.com/ayhamshalabi/FigCraft_Studio.git "$env:USERPROFILE\FigCraft_Studio"
     New-Item -ItemType Directory -Force "$env:USERPROFILE\.codex\skills" | Out-Null
     Get-ChildItem "$env:USERPROFILE\FigCraft_Studio\skills" -Directory | ForEach-Object { Copy-Item $_.FullName "$env:USERPROFILE\.codex\skills\$($_.Name)" -Recurse -Force }
     ```
2. Register `figcraft-cli mcp` globally (replace `<USER_HOME>` and `<PROJECTS_ROOT>` with absolute paths):
   ```bash
   codex mcp add figcraft-window -- figcraft-cli mcp \
     --automation-read-root "<USER_HOME>/Documents/ArtCraft/Agents/FigCraft" \
     --automation-write-root "<USER_HOME>/Documents/ArtCraft/Agents/FigCraft" \
     --automation-read-root "<PROJECTS_ROOT>" \
     --automation-write-root "<PROJECTS_ROOT>" \
     --when-closed headless --timeout 300
   ```
3. *(Tip)* Point `~/.codex/AGENTS.md` to `~/FigCraft_Studio` so Codex can load `rules/design-standards.md`, `design-languages/`, `references/`, `assets/`, and `scripts/` when designing.

---

### 4. Gemini CLI

1. Clone globally and link (or copy) the skills into `~/.gemini/skills/` (or `~/.agents/skills/`):
   ```bash
   git clone https://github.com/ayhamshalabi/FigCraft_Studio.git ~/FigCraft_Studio
   mkdir -p ~/.gemini/skills && ln -s ~/FigCraft_Studio/skills/* ~/.gemini/skills/
   ```
2. Run `/skills reload` inside Gemini CLI (if already open).
3. Add the `figcraft-window` MCP block from [`manifests/mcp.macos-linux.json`](manifests/mcp.macos-linux.json) or [`manifests/mcp.windows.json`](manifests/mcp.windows.json) into your Gemini CLI MCP settings with concrete absolute paths.

---

### 5. Any Other AI Agent (Cursor, Windsurf, Cline, Zed, etc.)

1. Clone `https://github.com/ayhamshalabi/FigCraft_Studio.git` anywhere on your machine.
2. Add the single `figcraft-window` `stdio` MCP entry from [`manifests/mcp.windows.json`](manifests/mcp.windows.json) or [`manifests/mcp.macos-linux.json`](manifests/mcp.macos-linux.json) to your agent's global MCP config, replacing `<USER_HOME>` and `<PROJECTS_ROOT>` with real absolute paths.
3. Point your agent's rules/instructions to `rules/design-standards.md` and whichever `skills/*/SKILL.md` workflow you want to run.

*(This repo intentionally has no root `mcp_config.json` because some apps spawn plugin MCP servers with the plugin folder as `cwd`, which breaks relative paths. Always configure concrete roots in your global user config.)*

---

## Quick Start

1. **First-time setup** *(in Antigravity; other agents use the MCP commands above)*:
   ```text
   /figcraft-setup
   ```
2. **Explore 3 visual directions before building:**
   ```text
   /design-explore 3 directions for a calm specialty coffee ordering app
   ```
3. **Design full screens with a real design system:**
   ```text
   /design-ui Create a mobile budgeting app with a 00 - Design System page using Google Material 3
   ```
4. **Audit before handoff (zero screenshots, pure JSON):**
   ```text
   /design-audit
   ```
5. **Turn the approved design into code** *(in a fresh chat)*:
   ```text
   /figcraft-to-code Implement the approved v2 screens in React + Tailwind
   ```

---

## All 11 Commands

| Command | When to Use | What It Does |
| --- | --- | --- |
| `/figcraft-setup` | First time / troubleshooting | Finds `figcraft-cli`, guides `PATH` setup, registers global `figcraft-window` MCP, and checks live connection. |
| `/figcraft-help` | Anytime | Quick reference of commands, design-language presets, bundled offline icon packs, offline design-data CSVs (`/figcraft-help data`), and steering dials. |
| `/design-explore` | Before committing | Researches references and draws 2–3 genuinely different visual directions side-by-side. |
| `/design-ui` | Core design & edits | Writes a `DESIGN_BRIEF.md`, builds `00 - Design System`, creates screens with canonical OS status bars, runs 1-shot `v1` QA, and versions `v1 -> v2`. |
| `/design-states` | Edge cases | Adds Loading (Skeleton), Empty, Error, and Long-Text Overflow frames beside any screen. |
| `/design-rtl` | Arabic / Hebrew UI | Mirrors a screen into RTL with native direction, selective icon flipping, and logical CSS notes *(status bars stay hardware-pinned)*. |
| `/design-responsive` | Multi-device | Generates Mobile, Tablet, and Desktop variants tagged with `responsive.set`. |
| `/design-prototype` | Flows & animation | Wires UI-matched interactive flows (`smartAnimate`, springs, `Motion` tokens, micro-states) plus custom Animation Tab timelines on `03 - Motion Lab`. |
| `/design-audit` | QA & cleanup | JSON-first audit checking fonts, layer names, hardcoded colors, WCAG contrast, Auto Layout, status bar centering/geometry, and anti-slop rules. |
| `/design-tokens-sync` | Token sync | Syncs `00 - Design System` variables with DTCG `tokens.json`, CSS, Tailwind v4, Dart, or Uno. |
| `/figcraft-to-code` | Fresh coding chat | Exports approved versions, DTCG tokens, Code Connect mappings, and assets into polished production code. |

---

## Built-In Design Languages & References (Loaded On Demand)

Only loaded when you ask for them — zero wasted context tokens:

- **Google Material 3 Expressive** — [`design-languages/google-material-3.md`](design-languages/google-material-3.md)
- **Apple Human Interface Guidelines (Liquid Glass)** — [`design-languages/apple-hig.md`](design-languages/apple-hig.md)
- **Samsung One UI (7 / 8)** — [`design-languages/samsung-one-ui.md`](design-languages/samsung-one-ui.md)
- **Microsoft Fluent 2 (WinUI 3 & React v9)** — [`design-languages/microsoft-fluent-2.md`](design-languages/microsoft-fluent-2.md)
- **Canonical OS Status Bars & Micro-Visualizations** — [`references/os-chrome-and-viz.md`](references/os-chrome-and-viz.md) *(exact iOS 27 Dynamic Island & stock Android 17 Pixel status bar components, icon source order & offline extractor usage, gradient bars, radial gauges, sparklines, and `text.fit` — uses neutral color placeholders instead of canned palettes)*
- **Taste & Art-Direction Playbooks** — [`references/taste-craft.md`](references/taste-craft.md) *(5 distinct archetype playbooks, steering dials, layout rhythm/grids, heroes, cards/panels, OKLCH calibration, palette rotation, typography, diagrams/data pictures, photography, drawn objects/mascots — adapted from `taste-skill` v2.6 & `taste-skill-classics`)*
- **Visual Worlds, Modes & Steering Playbooks** — [`references/impeccable-craft.md`](references/impeccable-craft.md) *(5-step world derivation, AI-default cluster guardrails, `Operate`/`Persuade`/`Experience`/`Read` rules, `typeset`/`colorize`/`layout`, 6 steering cues `bolder`/`quieter`/`distill`/`delight`/`clarify`/`polish`, native adaptation — adapted from `impeccable` v4.13.21)*
- **Static Micro-Craft, Research & `break-ui` Catalog** — [`references/visual-microcraft.md`](references/visual-microcraft.md) *(static craft fixes, Apple static surfaces/type/foundations, evidence discipline, taste-capture, 19 failure signatures, 77-row stress-test fixture catalog — adapted from `emilkowalski/skills` static craft only)*
- **Copy Craft, Critique Rubric, Hardening & Honest Gates** — [`references/copy-and-qa.md`](references/copy-and-qa.md) *(Voice Card, 12 registers, 14 hero forms, 1st/2nd-gen copy tells, Nielsen `/40`, Cowan `≤4` cognitive load, 5 personas, 5-dim `/20` audit, Arabic/Persian/Kurdish/Turkish hardening, 5 empty-state types, `unlazy` 4-pass & honest acceptance gates)*
- **SVG Illustration Style Catalog** — [`references/illustration-styles.md`](references/illustration-styles.md) *(14 sanitized style packs in `assets/illustration-styles/` + `isometric-v2`, universal SVG craft/handedness/pose/contact rules, seed-palette-only variable binding — adapted from `MengTo/Skills` `agent-skills/illustration/`, zero PNGs)*
- **Component State Machines & Precision Deltas** — [`references/state-machines.md`](references/state-machines.md) *(reachable-only state matrices, out-of-system grouped switcher, cue-gated `break` stress axes, `vN -> vN+1` removed-signals diff audit, and non-overlapping spacing/icon-stroke/token/copy precision deltas — adapted from `jakubkrehel/skills`)*
- **Extended Platform & WCAG 2.2 Specs** — `references/platform-specs/` ([`ipados.md`](references/platform-specs/ipados.md), [`macos.md`](references/platform-specs/macos.md), [`watchos.md`](references/platform-specs/watchos.md), [`visionos.md`](references/platform-specs/visionos.md), [`tvos.md`](references/platform-specs/tvos.md), [`web-wcag.md`](references/platform-specs/web-wcag.md) — *adapted from `ehmo/platform-design-skills`, zero `Apple_HIG.pdf`*)
- **Motion & Prototype Recipes** — [`references/motion-recipes.md`](references/motion-recipes.md) *(verified `proto.*`, `Motion` variable tokens, Animation Styles, `03 - Motion Lab` `motion.*` timelines, plus 4-Question Animation Gate, choreography, review, and motion vocabulary — adapted from `emilkowalski/skills`, loaded only by `/design-prototype`)*
- **Phase 2 Code Polish Checklist** — [`references/code-polish-checklist.md`](references/code-polish-checklist.md) *(accessibility, motion performance, mobile-native web, zero CLS — used only in `/figcraft-to-code`)*

---

## Bundled Offline Icon Packs (`assets/icons/`)

**15,837 unique icons (24,776 SVGs)** stored as compact, checksum-verified `.tar.gz` archives (~3.4 MB total) with plain-text tag indexes and zero-dependency extractors (`scripts/get-icon.ps1` for Windows, `scripts/get-icon.sh` for macOS/Linux):

| Pack ID | Library | License | Icons / SVGs | Variants |
| :--- | :--- | :--- | :--- | :--- |
| `phosphor` | **[Phosphor Icons](https://phosphoricons.com)** (`@phosphor-icons/core@2.1.1`) | MIT | 1,512 / 9,072 | `regular`, `thin`, `light`, `bold`, `fill`, `duotone` |
| `tabler` | **[Tabler Icons](https://tabler.io/icons)** (`@tabler/icons@3.62.0`) | MIT | 5,750 / 7,129 | `outline`, `filled` |
| `lucide` | **[Lucide](https://lucide.dev)** (`lucide-static@1.96.0`) | ISC (+ Feather MIT) | 2,537 / 2,537 | `outline` |
| `hugeicons-free` | **[Hugeicons Free](https://hugeicons.com)** (`@hugeicons/core-free-icons@4.5.1`) | MIT *(Free tier only)* | 6,038 / 6,038 | `stroke-rounded` |

*(Intentionally excluded: **Wensity Icons** — non-MIT redistribution restriction — and **Hugeicons Pro** — paid seat-based commercial license.)*

Maintainers can rebuild packs reproducibly from pinned npm integrity hashes via `node scripts/build-icon-packs.mjs`.

## Offline Design Data (`assets/design-data/`)

10 compact, MIT-licensed CSV datasets (~523 KB uncompressed, checksum-verified in [`assets/design-data/manifest.json`](assets/design-data/manifest.json)) adapted from **[ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)** — queried completely offline via zero-dependency `scripts/get-style.ps1` (Windows) / `scripts/get-style.sh` (macOS/Linux) with no Python or Node required: `styles` (89), `colors` (194), `typography` (74), `products` (194), `ui-reasoning` (194), `charts` (25), `landing` (34), `ux-guidelines` (141), `app-interface` (32), and `motion` (20). Deprecated style aliases are skipped by default, and any pairing containing `Inter` is demoted in `brief` mode and flagged with `fontWarning`.

## Bundled Illustration Style Specs (`assets/illustration-styles/`)

14 sanitized, MIT-licensed SVG spot-illustration style specs (~126 KB, checksum-verified in [`assets/illustration-styles/manifest.json`](assets/illustration-styles/manifest.json), zero PNGs) adapted from **[MengTo/Skills](https://github.com/MengTo/Skills)** (`agent-skills/illustration/`) — documented with `isometric-v2` and handedness/pose/contact rules in [`references/illustration-styles.md`](references/illustration-styles.md). Every upstream palette sets `seedPaletteOnly: true` so production builds always bind vector children to the project's canonical `"Color"` variables.

---

## The Two-Chat Workflow (Saves Huge Tokens)

1. **Chat 1 — Design:** Explore, build `00 - Design System`, iterate `v1 -> v2 -> v3`, add states/responsive/prototypes, run `/design-audit`, and save a milestone (`file.saveVersion`).
2. **Chat 2 — Code:** Open a **fresh chat** (dropping all canvas iteration history), run `/figcraft-to-code`, pick your approved version, and generate clean, token-backed code with tactile interaction polish and `prefers-reduced-motion` support.

---

## Updating, Uninstalling & Troubleshooting

- **Update:** Run `git pull` inside your cloned `FigCraft_Studio` folder (e.g., `~/.gemini/config/plugins/figcraft-studio` or `~/FigCraft_Studio`).
- **Uninstall:** Delete that folder and remove your global `figcraft-window` MCP entry (and any skill links/copies in `~/.claude/skills/`, `~/.codex/skills/`, or `~/.gemini/skills/`).
- **`figcraft-cli` not found:** Make sure FigCraft's install directory is in your system `PATH`, then restart your agent app.
- **Root mismatch / write rejected:** Every `--automation-read-root` and `--automation-write-root` path must already exist on disk as a concrete absolute path. Re-run `/figcraft-setup` (or check your agent's MCP config) to match the folder authorized in FigCraft **Preferences → AI agents…**.
- **Missing OS fonts (`SF Pro`, `Segoe UI Variable`, `SamsungOne`):** Run `/design-audit` (`file.fontReport`). FigCraft bundles OFL fallbacks (`Inter`, `Roboto`, `Noto Sans`, `Noto Sans Arabic`, `Liberation Mono`). See [`manifests/platform-matrix.json`](manifests/platform-matrix.json).

---

## Thank You & Open-Source Credits

FigCraft Studio stands on the shoulders of generous open-source builders. A huge thank you to every creator and team whose work inspired or powered parts of this plugin:

- **[storytold (ArtCraft)](https://github.com/storytold)** — Creators of **[FigCraft](https://github.com/storytold/figcraft)** and `figcraft-cli`, the fast open-source design engine that makes this entire workflow possible.
- **[Leonxlnx](https://github.com/Leonxlnx)** — Author of **[taste-skill](https://github.com/Leonxlnx/taste-skill)**, **[taste-skill-classics](https://github.com/Leonxlnx/taste-skill-classics)**, and **[unlazy](https://github.com/Leonxlnx/unlazy)** *(MIT License)* — Design Read, business-type matching, anti-slop bans, steering dials, plain-language copywriting, and acceptance criteria.
- **[Emil Kowalski](https://github.com/emilkowalski)** — Author of **[emilkowalski/skills](https://github.com/emilkowalski/skills)** *(MIT License)* — Emil Design Engineering motion/spring discipline, mobile-native web polish, zero-CLS rules, static visual micro-craft, and adversarial UI stress tests.
- **[Paul Bakaus](https://github.com/pbakaus)** — Author of **[impeccable](https://github.com/pbakaus/impeccable)** ([impeccable.style](https://impeccable.style)) *(Apache License 2.0)* — surface intent modes, anti-slop checks, bounded audits with `P0–P3` severity bands, platform "slop tests", and steering cues.
- **[Julien Thibeaut (Ibelick)](https://github.com/ibelick)** — Author of **[ui-skills](https://github.com/ibelick/ui-skills)** and **[skills](https://github.com/ibelick/skills)** *(MIT License)* — evidence-first audit posture, accessibility, baseline UI, and motion-performance checklists.
- **[Vercel Labs](https://github.com/vercel-labs)** — Authors of **[web-interface-guidelines](https://github.com/vercel-labs/web-interface-guidelines)** and MIT-licensed skills in **[agent-skills](https://github.com/vercel-labs/agent-skills)** (`composition-patterns`, `react-view-transitions`) *(MIT License)* — Phase 2 web guidelines, compound components, and native View Transitions.
- **[Phosphor Icons](https://github.com/phosphor-icons/core)** *(MIT)*, **[Tabler Icons](https://github.com/tabler/tabler-icons)** *(MIT)*, **[Lucide](https://github.com/lucide-icons/lucide)** *(ISC + Feather MIT)*, and **[Hugeicons Free](https://github.com/hugeicons/hugeicons)** *(MIT, Stroke Rounded free tier only)* — bundled offline SVG icon packs powering crisp multi-path icons without requiring manual downloads.
- **[Next Level Builder — ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)** *(MIT License)* — 10 lean offline CSV reference datasets (`assets/design-data/`) covering styles, domain palettes, font pairings, industry reasoning, charts, landing patterns, UX/app guidelines, and motion tiers.
- **[Meng To — MengTo/Skills](https://github.com/MengTo/Skills)** *(MIT License)* — 14 SVG spot-illustration style specs (`assets/illustration-styles/`) + `isometric-v2` cutaway rules and hand/pose/contact craft discipline in [`references/illustration-styles.md`](references/illustration-styles.md).
- **[Jakub Krehel — jakubkrehel/skills](https://github.com/jakubkrehel/skills)** *(MIT License)* — non-overlapping component state-machine workbenches, cue-gated stress axes, removed-signals diff checks, and micro-precision deltas in [`references/state-machines.md`](references/state-machines.md).
- **[ehmo — platform-design-skills](https://github.com/ehmo/platform-design-skills)** *(MIT License)* — on-demand native specs for `iPadOS`, `macOS`, `watchOS`, `visionOS`, `tvOS`, and `Web WCAG 2.2` under `references/platform-specs/`.

For full copyright notices, MIT license texts, and Apache-2.0 modification notices, see [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).
