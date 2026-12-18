# Changelog

All notable changes to `figcraft-studio` are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-12-18

### Added

- **Core Antigravity Plugin Bundle:**
  - `plugin.json` manifest and portable `mcp_config.json` defining `figcraft-window` (`--when-closed headless`) and `figcraft-headless` MCP servers for native `storytold/figcraft` (`figcraft-cli mcp`).
  - Global canvas governance rules in `rules/design-standards.md` enforcing non-destructive `v1 -> v2` versioning, on-canvas changelogs, `99 - Archive` pruning + read ban, `00 - Design System` first, batched mutations, zero unsolicited PNG renders, Business-Type Aesthetic Matching, anti-slop bans, and the Font-Conflict Precedence Rule.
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
  - `manifests/mcp.macos-linux.json`, `manifests/mcp.windows.json`, and `manifests/platform-matrix.json`.
  - GitHub Actions validation workflow (`.github/workflows/validate-plugin.yml`) enforcing JSON/YAML syntax, required plugin files, skill frontmatter, and zero hardcoded paths or secrets.
  - Full MIT and Apache-2.0 open-source attributions in `THIRD_PARTY_NOTICES.md`.
