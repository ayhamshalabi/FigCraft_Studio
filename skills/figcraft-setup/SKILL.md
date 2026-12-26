---
name: figcraft-setup
description: >-
  One-time interactive setup wizard for native FigCraft desktop (storytold/figcraft)
  and figcraft-cli MCP across Windows, macOS, and Linux. Detects figcraft-cli and
  PATH, locates the FigCraft authorized folder, asks for the user's projects root,
  and registers bare figcraft-window (with --when-closed headless; figcraft-headless
  optional opt-in) in global ~/.gemini/config/mcp_config.json without modifying
  plugin files. Use when the user runs /figcraft-setup, asks to install or configure
  FigCraft MCP, or hits a missing figcraft-window / unauthorized agent folder error.
  Do not use for drawing UI screens or generating application code.
---

# FigCraft Setup Wizard (`/figcraft-setup`)

One-time interactive setup and troubleshooting wizard for native `storytold/figcraft` desktop and `figcraft-cli` MCP across Windows, macOS, and Linux.

> **Architecture Rule (Never Violate):**
> - **Never** create or edit `mcp_config.json` inside the `figcraft-studio` plugin directory. Antigravity spawns plugin-bundled MCP servers with `cwd` set to the plugin folder (which mis-confines relative `"."` roots) and namespaces them as `figcraft-studio_*`.
> - **Always** register bare `figcraft-window` (with `--when-closed headless`) in the user's machine-local global MCP config by default — keeping `figcraft-headless` as an optional opt-in to cut MCP tool-schema token overhead in half:
>   - **Windows:** `%USERPROFILE%\.gemini\config\mcp_config.json`
>   - **macOS / Linux:** `~/.gemini/config/mcp_config.json`
> - **Concrete Absolute Paths Only:** `figcraft-cli` does **not** expand `%USERPROFILE%`, `~`, or `$ENV` variables (passing them fails with `os error 3: The system cannot find the path specified`), and every `--automation-read-root` / `--automation-write-root` directory must already exist on disk.

---

## Step 1 — Detect OS, `figcraft-cli`, and `PATH`

Run read-only checks to locate `figcraft-cli` on `PATH` or in standard install directories:

- **Windows (PowerShell):**
  - Check `Get-Command figcraft-cli -ErrorAction SilentlyContinue`.
  - Fallback install paths: `C:\Program Files\ArtCraft\FigCraft\figcraft-cli.exe` or `%LOCALAPPDATA%\Programs\ArtCraft\FigCraft\figcraft-cli.exe`.
- **macOS (zsh/bash):**
  - Check `command -v figcraft-cli`.
  - Fallback install paths: `/Applications/FigCraft.app/Contents/MacOS/figcraft-cli`, `/usr/local/bin/figcraft-cli`, or `/opt/homebrew/bin/figcraft-cli`.
- **Linux (bash):**
  - Check `command -v figcraft-cli`.
  - Fallback install paths: `/usr/local/bin/figcraft-cli`, `/usr/bin/figcraft-cli`, or `$HOME/.local/bin/figcraft-cli`.

If found, verify its version and supported flags:

```text
figcraft-cli --version
figcraft-cli mcp --help
```

Confirm the binary supports repeatable `--automation-read-root <DIR>` and `--automation-write-root <DIR>`, `--when-closed headless`, `--headless`, and `--timeout` (do **not** use deprecated `--attach` or `--control` flags).

---

## Step 2 — Detect Default FigCraft Agent Folder & Ask for Projects Root

1. **Detect the user's concrete home directory** via the OS environment (`$env:USERPROFILE` on Windows, `$HOME` on macOS/Linux) and check whether the default FigCraft authorized agent folder exists:
   - **Windows:** `<USER_HOME>\Documents\ArtCraft\Agents\FigCraft`
   - **macOS / Linux:** `<USER_HOME>/Documents/ArtCraft/Agents/FigCraft`
   - Note whether the folder exists on disk. If the user configured a custom folder in FigCraft (**Preferences -> AI agents…**), note that path as well — **every** folder authorized in the open FigCraft window must be covered by `--automation-read-root` and `--automation-write-root`, otherwise `figcraft-cli` refuses live-window calls with no headless fallback.
2. **Ask the user for their main projects root folder** (for example, `C:\Projects` on Windows or `<USER_HOME>/Projects` on macOS/Linux, or the current workspace root) so `figcraft-window` can read/write `.figcraft` files and export assets across their repositories.
3. Verify that every selected root directory exists on disk before proposing the config.
4. *(Optional opt-in only)* Only include a separate `figcraft-headless` server if the user explicitly asks for a dedicated always-headless MCP server alongside `figcraft-window`; by default, `figcraft-window` with `--when-closed headless` already covers both live-window and closed-app headless execution with half the MCP tool-schema tokens.

---

## Step 3 — Stop & Ask Gate (Required Before Any System Change)

Before making **any** change to the user's machine:

1. **STOP and ask the user for explicit approval** before:
   - Downloading or installing FigCraft / `figcraft-cli`.
   - Modifying the user's OS `PATH` environment variable (Windows User `PATH`, `~/.zshrc`, or `~/.bashrc`) or creating a symlink.
   - Creating or updating the user's global `~/.gemini/config/mcp_config.json`.
2. Present the exact `PATH` command (if needed) and the exact `figcraft-window` JSON entry (plus optional `figcraft-headless` only if the user opted in) you plan to merge into `~/.gemini/config/mcp_config.json` (preserving all existing entries such as other MCP servers), and wait for confirmation.

### `PATH` Registration Guidance (Only After Approval)

- **Windows:** Append the detected FigCraft install directory (e.g., `C:\Program Files\ArtCraft\FigCraft`) to the User `PATH` environment variable so `mcp_config.json` can invoke `figcraft-cli` directly.
- **macOS / Linux:** Create a symlink at `/usr/local/bin/figcraft-cli` (or `$HOME/.local/bin/figcraft-cli` if already on `PATH`).

---

## Step 4 — Merge Global `mcp_config.json` (After Approval)

Reference templates live in `manifests/mcp.windows.json` and `manifests/mcp.macos-linux.json` (using `<USER_HOME>` and `<PROJECTS_ROOT>` placeholders). Substitute the user's **concrete absolute paths** and merge **only `figcraft-window`** by default into the `mcpServers` object of global `~/.gemini/config/mcp_config.json` without removing any existing servers:

- **`figcraft-window` (Default — Live Window + Automatic Headless Fallback):**
  - `command`: `"figcraft-cli"`
  - `args`:
    ```json
    [
      "mcp",
      "--automation-read-root", "<CONCRETE_AGENT_FOLDER>",
      "--automation-write-root", "<CONCRETE_AGENT_FOLDER>",
      "--automation-read-root", "<CONCRETE_PROJECTS_ROOT>",
      "--automation-write-root", "<CONCRETE_PROJECTS_ROOT>",
      "--when-closed", "headless",
      "--timeout", "300"
    ]
    ```
  - `timeoutSeconds`: `300`

### Optional Opt-In: Dedicated `figcraft-headless` Server

Do **not** add `figcraft-headless` unless the user explicitly asks for a separate always-headless MCP server (registering both duplicates all 28 FigCraft MCP tool schemas in context). If the user opts in, add:

- **`figcraft-headless` (Optional Opt-In — Always-Headless Engine):**
  - `command`: `"figcraft-cli"`
  - `args`:
    ```json
    [
      "mcp",
      "--headless",
      "--automation-read-root", "<CONCRETE_AGENT_FOLDER>",
      "--automation-write-root", "<CONCRETE_AGENT_FOLDER>",
      "--automation-read-root", "<CONCRETE_PROJECTS_ROOT>",
      "--automation-write-root", "<CONCRETE_PROJECTS_ROOT>",
      "--timeout", "300"
    ]
    ```
  - `timeoutSeconds`: `300`

*(If the FigCraft agent folder is inside `<CONCRETE_PROJECTS_ROOT>`, or if the user only uses a single root, avoid duplicating identical root pairs. Never write any files inside `.agents/plugins/figcraft-studio/` or `~/.gemini/config/plugins/figcraft-studio/`.)*

---

## Step 5 — Manual In-App Authorization & MCP Reload Checklist

Guide the user to complete these steps:

1. Open **FigCraft** desktop.
2. Open **Preferences -> AI agents…** (or on ArtCraft Launcher-managed builds, check the **ArtCraft Launcher** AI-MCP switch).
3. Enable **Let AI agents use this window**.
4. Confirm every authorized agent folder listed in FigCraft is covered by the concrete roots written into global `~/.gemini/config/mcp_config.json`.
5. **Reload MCP Servers** in Antigravity via **Additional Options (...) > MCP Servers** (or restart Antigravity if `PATH` was updated) so bare `figcraft-window` connects cleanly.
6. *Offline Icon Packs Already Bundled (In-App Download Optional):* FigCraft Studio ships **4 free, MIT/ISC icon packs offline** inside `assets/icons/` (**Phosphor Icons**, **Tabler Icons**, **Lucide**, and **Hugeicons Free** *Stroke Rounded* — extracted automatically via `scripts/get-icon.ps1` / `scripts/get-icon.sh` with no setup needed). Optionally, inside FigCraft desktop's **Icons** tab, users can still click **Download** for **Phosphor Icons** and/or **Bootstrap Icons** to browse and drag-and-drop icons visually (or let agents use `icons.search` + `icons.insert`).
7. *Headless Fallback Note:* When FigCraft desktop is closed (or live-window authorization is not enabled on the current build), `figcraft-window` (`--when-closed headless`) automatically serves an isolated headless session confined to your configured roots; you can open the saved `.figcraft` file directly in FigCraft desktop to inspect it.

---

## Step 6 — Connection Verification

Once the user confirms MCP servers have been reloaded:

1. Call `agent_folders` via **`figcraft-window`** (and via `figcraft-headless` only if opted in).
2. Report:
   - Detected OS and `figcraft-cli` version.
   - Whether `figcraft-cli` is reachable on `PATH`.
   - The concrete automation roots registered in global `~/.gemini/config/mcp_config.json`.
   - Whether `figcraft-window` connected to the live FigCraft window cleanly or fell back to confined headless mode.
3. On a successful setup, print this 2-line quick-start pointer:
   - Start designing screens with `/design-ui` (or `/design-explore` to compare visual directions).
   - Run `/figcraft-help` anytime to list all commands, installed design languages, and steering dials.
