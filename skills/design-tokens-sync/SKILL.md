---
name: design-tokens-sync
description: >-
  Manual trigger only (/design-tokens-sync). Synchronizes design tokens
  bidirectionally between FigCraft's 00 - Design System variables and repository
  token files (W3C DTCG tokens.json, CSS custom properties, Tailwind v4 @theme,
  Dart, or Uno) using native variable.export and variable.import commands.
  Invoke only when the user explicitly runs /design-tokens-sync or asks to
  export, import, or diff FigCraft design tokens.
---

# Design Tokens Sync (`/design-tokens-sync`)

Keep FigCraft's `00 - Design System` variable collections and your codebase's token files (`tokens.json` in W3C DTCG 2025.10 format, CSS, Tailwind v4, Dart, or Uno) cleanly synchronized without manual copy-paste drift.

---

## Step 1 — Confirm Direction & Scope

Determine which operation the user wants:

- **`export` (FigCraft -> Repo):** Export FigCraft variable collections to W3C DTCG `tokens.json` and/or framework token outputs (`css`, `tailwind`, `dart`, `uno`, `json`).
- **`import` (Repo -> FigCraft):** Import an existing W3C DTCG `tokens.json` or FigCraft local variables JSON file into the open `.figcraft` document's variable collections.
- **`diff` (Dry-Run Audit):** Compare current FigCraft collections/modes (`variable.list` / `variable.export {format: "dtcg"}`) against the repository's `tokens.json` before changing anything.

---

## Step 2 — Export Workflow (FigCraft -> Codebase)

1. Inspect existing collections via `variable.list` so you know exact collection names and modes — confirm `"Color"` uses exact Title Case modes `["Light", "Dark"]` (mode names are case-sensitive in CSS `[data-color="Dark"]`, DTCG, and Uno `ThemeDictionaries`), with zero accidental `#000000` missing-mode fallbacks or unintended `Light == Dark` duplicates.
2. Export canonical W3C DTCG tokens via FigCraft's verified engine command (derived `{alpha}` and `{mix}` color variables resolve automatically per mode):
   - `variable.export {format: "dtcg", path: "<workspace>/tokens.json"}` (optional `collections: [...]` and `mode: "Light"`).
3. If the user also wants direct framework stylesheets/constants, run the matching verified format(s):
   - `variable.export {format: "css", path: "<path>/tokens.css"}`
   - `variable.export {format: "tailwind", path: "<path>/theme.css"}`
   - `variable.export {format: "dart", path: "<path>/tokens.dart"}`
   - `variable.export {format: "uno", path: "<path>/Tokens.xaml.cs"}`
   - `variable.export {format: "json", path: "<path>/figcraft-variables.json"}` (includes `textStyles` extension for lossless FigCraft round-tripping).
4. Inspect any returned `warnings` array (e.g., easing variables omitted in DTCG) and report them clearly to the user.

---

## Step 3 — Import Workflow (Codebase -> FigCraft)

1. **Safety Gate:** Before importing external tokens into an existing `.figcraft` file:
   - Show a brief diff summary (collections to be added/updated, mode names, variable count).
   - If existing tokens will be overwritten, **pause for user confirmation**.
   - Call `file.saveVersion {name: "Pre-Token-Import Backup", description: "Snapshot before variable.import"}` so the user can always roll back cleanly via `version.restore`.
2. Run FigCraft's verified import command:
   - `variable.import {variables: "<path/to/tokens.json>"}` (accepts both W3C DTCG `$value` files and FigCraft `variable.export` JSON files).
3. Run `variable.list` to audit the imported modes (confirm exact `"Light"` / `"Dark"` names, zero silent `#000000` missing-mode fallbacks, and zero accidental `Light == Dark` duplicates), report returned `{collections, variables, updated, styles, warnings}` counts, and verify `00 - Design System` bindings remain intact.
4. Save the `.figcraft` file (`file.save` / `file.saveAs`).

---

## Step 4 — Verification Notes

- Never invent unsupported `variable.export` formats; supported verified formats are strictly `json`, `dtcg`, `css`, `tailwind`, `dart`, and `uno`.
- Never write absolute personal machine paths into exported token metadata or docs.
