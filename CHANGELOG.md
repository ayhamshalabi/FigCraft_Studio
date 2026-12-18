# Changelog

All notable changes to `figcraft-studio` are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.1.0] - 2026-12-18

### Changed & Added

- **Native Platform Anatomy Overhaul (`design-languages/*.md`):**
  - Rebuilt all 5 on-demand presets against latest official docs — Apple HIG (Liquid Glass & SF Symbols), Google Material 3 Expressive (tonal containers, 30-style type ramp, expanded shape library, Android chrome), Microsoft Fluent 2 / WinUI 3 (Windows 11 `AppWindowTitleBar`, `NavigationView`, Mica/Acrylic, `1px` elevation strokes), Samsung One UI 7/8 (Viewing vs. Interaction areas, Squircle geometry, Now Bar), and IBM Carbon v11 (`UI Shell`, 4 inline themes, layer tokens, `0px` sharpness) — each with Native Chrome & Hardware Framing, Materials/Depth, Typography Weights, Iconography/Component Idioms, and an explicit Anti-Patterns / Never Mix checklist.
- **Mandatory Pre-Brief Web Research Gate (`/design-ui` & `/design-explore`):**
  - Requires 2–3 targeted web searches before drafting `DESIGN_BRIEF.md` on every new design or visual direction (even when a company design language is explicitly requested), distilling 3–5 concrete visual takeaways + sources into an `"Inspiration & Platform Fidelity Notes"` block before touching the canvas.
  - Token-saving scope rule skips web research on minor incremental `v1 -> v2` revisions unless fresh inspiration or a design-language switch is requested.
- **Platform Fidelity & Anti-Pattern Audit Pass (`/design-audit`):**
  - Added a JSON-first, zero-automatic-PNG-render audit pass (`Section C`) flagging cross-platform chrome leaks, surface-material drift, off-spec typography weights, and native control/geometry violations against the active design-language preset.

## [1.0.0] - 2026-12-18

### Added

- **Core Antigravity Plugin Bundle:**
  - `plugin.json` manifest following Antigravity's exact top-level schema, with global MCP registration via `/figcraft-setup` (defaulting to single-server `figcraft-window` with `--when-closed headless` to minimize MCP token overhead; `figcraft-headless` optional opt-in).
  - Strictly scoped UI design governance rules in `rules/design-standards.md` (dormant on unrelated coding tasks) enforcing a pre-flight MCP connection guard, non-destructive `v1 -> v2` versioning, on-canvas changelogs, `99 - Archive` pruning + read ban, `00 - Design System` first, batched mutations, zero unsolicited PNG renders, Business-Type Aesthetic Matching, anti-slop bans, and the Font-Conflict Precedence Rule.
- **10 Lifecycle Skills:**
  - `/figcraft-setup` — Cross-OS detection, `PATH` registration guidance, and live/headless MCP verification.
  - `/design-explore` — 2–3 side-by-side A/B visual explorations with optional 1–10 steering dials.
  - `/design-ui` — Core iterative UI/UX screen design and non-destructive revision workflow.
  - `/design-states` — Loading (Skeleton), Empty, Error, and Long-Text Overflow state generation.
  - `/design-rtl` — Optional, dormant-on-LTR mirrored RTL generation with native text direction and logical-property handoff notes.
  - `/design-responsive` — Mobile, Tablet, and Desktop breakpoint generation tagged with `responsive.set`.
  - `/design-prototype` — Interactive flows, transitions, overlays, and back actions in FigCraft.
  - `/design-audit` — Zero-vision-token JSON audit (`file.fontReport`, `design.audit`, `inspect.contrast`) plus anti-slop craft checks.
  - `/design-tokens-sync` — Bidirectional sync for W3C DTCG `tokens.json`, CSS, Tailwind v4, Dart, and Uno formats.
  - `/figcraft-to-code` — Fresh-chat Phase 2 code handoff with W3C DTCG tokens, Code Connect mappings, asset export, and tactile interaction polish.
- **5 On-Demand Company Design Languages:**
  - Google Material 3, Apple HIG, Samsung One UI, Microsoft Fluent 2 (WinUI 3 & Fluent UI React v9), and IBM Carbon (v11).
- **Multi-Platform Packaging & CI:**
  - `manifests/mcp.macos-linux.json`, `manifests/mcp.windows.json`, and `manifests/platform-matrix.json` using explicit `<USER_HOME>` and `<PROJECTS_ROOT>` placeholders.
  - One-command project linkers (`scripts/link-project.ps1` Windows Directory Junction and `scripts/link-project.sh` macOS/Linux symlink) for isolated workspace linking from a single clone.
  - GitHub Actions validation workflow (`.github/workflows/validate-plugin.yml`) enforcing JSON/YAML syntax, required plugin files, skill frontmatter, and zero hardcoded paths or secrets.
  - Full MIT and Apache-2.0 open-source attributions in `THIRD_PARTY_NOTICES.md`.
