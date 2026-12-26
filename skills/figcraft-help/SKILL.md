---
name: figcraft-help
description: >-
  Manual trigger only (/figcraft-help). Displays a read-only quick reference of
  available FigCraft Studio commands, installed design-language presets,
  steering dials, and core safety habits; invoke only when explicitly requested.
---

# FigCraft Help (`/figcraft-help`)

Print a concise, up-to-date quick reference cheat sheet for **FigCraft Studio** by inspecting the plugin's own `skills/` and `design-languages/` directories dynamically.

> **Strict Read-Only & Zero-Side-Effect Policy:**
> - **Manual / explicit invocation ONLY:** Remain completely dormant in normal chats so this skill consumes zero context tokens unless the user explicitly runs `/figcraft-help` (or asks for a FigCraft Studio command/preset cheat sheet).
> - **Read-only plugin inspection ONLY:** Read only files inside this plugin's `skills/`, `design-languages/`, `references/platform-specs/`, `assets/icons/manifest.json`, `assets/design-data/manifest.json`, and `assets/illustration-styles/manifest.json` paths.
> - **NEVER** call any FigCraft MCP tools (`figcraft-window`, `figcraft-headless`, `inspect_document`, `batch`, etc.).
> - **NEVER** open, modify, or save `.figcraft` canvas files or edit plugin files.
> - **NEVER** run `screenshot`, `render`, or `figcraft-cli` commands.

---

## Step 1 — Locate Plugin Root & Check Optional Filter

1. Resolve the active `figcraft-studio` plugin root relative to this skill file (`../../` from `skills/figcraft-help/SKILL.md`, typically `~/.gemini/config/plugins/figcraft-studio` or `<workspace>/.agents/plugins/figcraft-studio`). Never hardcode personal user paths.
2. Check if the user supplied an optional filter argument:
   - **`languages`** (also matches `language`, `presets`, `design-languages`): Skip skill listing and output **only** Section B (Installed Design Languages + usage example).
   - **`dials`** (also matches `steering`, `modes`): Skip disk inspection if not needed and output **only** Section C (Optional Steering Controls + usage example).
   - **`icons`** (also matches `icon`, `packs`, `icon-packs`): Skip other sections and output **only** Section D (Bundled Offline Icon Packs + extraction example).
   - **`data`** (also matches `styles`, `palettes`, `design-data`, `csv`): Skip other sections and output **only** the Offline Design Data lookup note (from `assets/design-data/manifest.json` + `scripts/get-style.*` examples).
   - **No filter (default):** Run dynamic discovery and output all five sections (A, B, C, D, and E).

---

## Step 2 — Dynamic Discovery (Do Not Hardcode Lists)

Unless filtered out by Step 1:

1. **Discover Skills (`skills/*/SKILL.md`):**
   - List every subdirectory inside `<plugin-root>/skills/`.
   - Read the YAML frontmatter (`name` and `description`) from each `skills/<folder>/SKILL.md` and condense each description to a single crisp sentence for the cheat sheet.
   - Group discovered commands cleanly into:
     - **Setup & Reference** (setup and help utilities such as `/figcraft-setup`, `/figcraft-help`)
     - **Phase 1 — Canvas Design & Audit** (all `/design-*` canvas creation, exploration, states, RTL, responsive, prototype, audit, and token-sync skills, plus any newly added Phase 1 skills)
     - **Phase 2 — Fresh-Chat Code Handoff** (code generation/handoff skills such as `/figcraft-to-code` and any newly added Phase 2 skills)
2. **Discover Design Languages (`design-languages/*.md`):**
   - List every `.md` file inside `<plugin-root>/design-languages/`.
   - Extract the filename slug (without `.md`, e.g., `apple-hig`, `google-material-3`, `samsung-one-ui`, `microsoft-fluent-2`, plus any custom presets added later) and read the first Markdown `#` heading line of each file to get its display name.
3. **Discover Bundled Offline Icon Packs (`assets/icons/manifest.json`):**
   - Read `<plugin-root>/assets/icons/manifest.json` (if present) and list each pack's `id`, `name`, `version`, `license`, `uniqueIcons`, `svgFileCount`, and `variants` — zero decompression or script execution needed.
4. **Discover Offline Design Data (`assets/design-data/manifest.json`):**
   - Read `<plugin-root>/assets/design-data/manifest.json` (if present) and list each domain's `domain`, `rows`, and `description`, plus source license (`MIT`).

---

## Step 3 — Output Concise Quick Reference Cheat Sheet

Render only the requested section(s) cleanly in Markdown, keeping the output scannable and copy-paste friendly.

### Section A — Available `/` Commands
Present a compact table (Command | Purpose) grouped under:
1. **Setup & Reference**
2. **Phase 1 — Canvas Design & Audit**
3. **Phase 2 — Fresh-Chat Code Handoff**

*(Populate every row strictly from Step 2 dynamic discovery so future skills appear automatically.)*

### Section B — Installed Design Languages (`design-languages/`)
List every `.md` preset discovered in `design-languages/` (slug + display title) and note that presets are loaded **on demand only** when requested (zero background token overhead).

Include a 1-line copy-paste usage example using a discovered preset slug:
```text
/design-ui Create a mobile coffee ordering app using apple-hig
```

### Section C — Optional Steering Controls

- **Surface Intent Modes:**
  - `Operate` — apps, dashboards, productivity tools, settings (scanability & ergonomics first)
  - `Persuade` — landing pages, pricing, onboarding conversion (focused narrative & primary CTA)
  - `Read` — documentation, articles, long-form reading (comfortable line length & typographic rhythm)
  - `Experience` — portfolios, galleries, editorial showcases (visual pacing & generous negative space)
- **Steering Dials (`1–10`):**
  - `DESIGN_VARIANCE` — `1` familiar convention | `5` balanced signature | `10` bold editorial asymmetry
  - `VISUAL_DENSITY` — `1` airy whitespace | `5` standard app rhythm | `10` compact data-dense workspace
  - `MOTION_INTENSITY` — `1` minimal/static | `4` crisp default | `10` expressive *(recorded in `DESIGN_BRIEF.md`; drives `/design-prototype` transitions & timelines and Phase 2 `/figcraft-to-code`)*

Include a 1-line copy-paste steering example:
```text
/design-ui Design a B2B billing dashboard — Operate, DESIGN_VARIANCE=4, VISUAL_DENSITY=7, MOTION_INTENSITY=3
```

### Section D — Bundled Offline Icon Packs (`assets/icons/`)
Present a compact table (Pack ID | Version | License | Icons / SVGs | Variants) populated strictly from `assets/icons/manifest.json`, noting they work completely offline via `scripts/get-icon.ps1` (Windows) / `scripts/get-icon.sh` (macOS/Linux) → `vector.generate {svg}` even if FigCraft desktop's Icons tab was never downloaded (and noting `Wensity Icons` and `Hugeicons Pro` are intentionally excluded).

Include a 1-line copy-paste lookup example:
```text
scripts/get-icon.ps1 search -Query "sun" -Limit 8   # or scripts/get-icon.sh search --query "sun" --limit 8
```

### Offline Design Data (`assets/design-data/` — Optional On-Demand)
If `assets/design-data/manifest.json` is present, list the discovered domains + row counts (`styles`, `colors`, `typography`, `products`, `ui-reasoning`, `charts`, `landing`, `ux-guidelines`, `app-interface`, `motion`) and note they work offline via `scripts/get-style.ps1` / `scripts/get-style.sh` (`domains`, `search`, `brief`) with zero Python/Node dependencies and automatic `Inter` warnings under the Strict Font Rule:
```text
scripts/get-style.ps1 brief -Query "medical clinic"   # or scripts/get-style.sh brief --query "medical clinic"
```

### Section E — Core Safety Habits
- **Non-Destructive Versioning (`v1` -> `v2`):** Revisions always duplicate the active frame/page side-by-side with an on-canvas changelog note (`file.saveVersion` on major pivots).
- **`99 - Archive` Pruning:** Keep only the 2–3 most recent versions on the active page; older versions move to `99 - Archive` (never read unless explicitly requested).
- **Two-Chat Handoff:** Keep Phase 1 canvas design in Chat 1, then run `/figcraft-to-code` in a fresh Chat 2 so design iterations cost zero coding tokens.
- **Filter Tip:** Run `/figcraft-help languages` for presets only, `/figcraft-help icons` for bundled offline icon packs only, `/figcraft-help data` for offline design-data CSV domains only, or `/figcraft-help dials` for steering modes and dials only.
