# Contributing to FigCraft Studio

Thank you for helping improve `figcraft-studio`! Every contribution must preserve the plugin's core principles: **token efficiency**, **strict native FigCraft compatibility (`storytold/figcraft`)**, **cross-OS portability**, and **clean open-source licensing**.

---

## Core Contribution Rules

1. **Target Native FigCraft Only:**
   - All commands, MCP tool calls, and CLI examples must target **`storytold/figcraft`** (`figcraft-cli`).
   - Verify every CLI flag and engine command against `figcraft-cli --help` and `figcraft-cli commands` before documenting it.
   - Never add Figma REST API integrations, FigJam workarounds, or deprecated `--attach` / `--control` flags.
2. **Preserve Token Efficiency:**
   - Keep `rules/design-standards.md` concise—it is always loaded when the plugin is enabled.
   - Optional skills must clearly state `"Manual trigger only (/<skill-name>)"` in their YAML frontmatter `description` so they do not auto-trigger unnecessarily.
   - Keep Phase 1 screenshot calls strictly bounded to **1 composite Visual Self-QA pass** on new `v1` builds / major layout pivots (zero unsolicited screenshots on minor `v1 -> v2` edits).
3. **Preserve Phase 1 vs. Phase 2 Isolation:**
   - Canvas design rules (`rules/design-standards.md`, `skills/design-*/SKILL.md`) govern visual structure, layout, tokens, and auditing in FigCraft.
   - Code-only CSS/spring/motion interaction engineering rules belong strictly in `skills/figcraft-to-code/SKILL.md`.
4. **Cross-OS Portability (Enforced in CI):**
   - Never commit hardcoded personal user-profile directories, drive-letter home paths, local environment files, or API/auth tokens.
   - Use relative paths (`.`), standard environment variables (`${FIGCRAFT_CLI_PATH}`, `${FIGCRAFT_AGENT_ROOT}`, `%USERPROFILE%`, `$HOME`), and bundled OFL fallback fonts (`Inter`, `Roboto`, `Noto Sans`, `Liberation Mono`) whenever OS-locked fonts are referenced.
5. **Open-Source Licensing & Attribution:**
   - Only incorporate ideas or references from free, open-source sources with permissive licenses (MIT, Apache-2.0, BSD, OFL). Never integrate paid or subscription-gated SaaS UI tools.
   - If you adapt guidelines from an open-source project, add complete attribution, copyright notice, and license/modification notices to `THIRD_PARTY_NOTICES.md` without removing existing notices.

---

## Adding a Company Design Language

1. Create `design-languages/<vendor-system>.md` (lowercase kebab-case).
2. Start with a clear on-demand loading note (`Load this preset only when the user explicitly requests ...`).
3. Structure each guide as a real **~180–240 line Native Platform Guide** with all 6 required sections (enforced in CI):
   - Philosophy & Visual Signature
   - Layout & Navigation Decision Matrix (by app archetype)
   - FigCraft 0.21.0 Material & Geometry Recipes (verified `node.set` / `effect.add` properties)
   - Complete Typography & Color Systems (authentic optical weights, Light/Dark/theme hexes, bundled OFL fallbacks)
   - Component Blueprints & Interactive States (internal anatomy, padding, `instanceSwap` icons, states)
   - Concrete Do vs. Don't Pairs
4. Register the new file in `manifests/platform-matrix.json` and `README.md`.

---

## Adding or Updating a Skill

1. Place each skill in `skills/<skill-name>/SKILL.md`.
2. Include valid YAML frontmatter with `name` (matching the directory name) and a crisp `description` specifying exact trigger conditions and non-trigger boundaries.
3. Document new skills in `README.md` (Antigravity auto-discovers `skills/*/SKILL.md` automatically without listing them in `plugin.json`).
4. Prefer batched mutations (`batch` / `command.batch`), scoped reads (`get_node`), and non-destructive versioning (`v1 -> v2` + `file.saveVersion`).

---

## Pre-PR Verification Checklist

Before submitting a pull request, confirm:

- [ ] All `.json` files parse cleanly (`plugin.json`, `manifests/*.json`), and no plugin-root `mcp_config.json` exists.
- [ ] Every skill in `skills/*/SKILL.md` has valid YAML frontmatter (`name`, `description`).
- [ ] `plugin.json` uses only supported Antigravity manifest fields (`name`, `displayName`, `version`, `description`, `suggestedPrompts`, etc.).
- [ ] No hardcoded personal paths, usernames, `.figcraft` scratch files, or secrets appear in tracked files.
- [ ] `THIRD_PARTY_NOTICES.md` remains intact and up to date.
- [ ] GitHub Actions workflow `.github/workflows/validate-plugin.yml` passes cleanly.
