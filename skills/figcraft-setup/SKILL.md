---
name: figcraft-setup
description: >-
  Cross-OS setup, detection, PATH registration, and MCP verification for native
  FigCraft desktop (storytold/figcraft) and figcraft-cli. Use when the user runs
  /figcraft-setup, asks to install or configure FigCraft MCP, or hits a missing
  figcraft-cli or unauthorized agent folder error. Do not use for drawing UI
  screens or generating application code.
---

# FigCraft Setup (`/figcraft-setup`)

Verify, configure, and troubleshoot the native `storytold/figcraft` desktop app and `figcraft-cli` MCP connection across Windows, macOS, and Linux.

---

## Step 1 — Detect OS & Locate `figcraft-cli`

Run a read-only check for `figcraft-cli` on `PATH` and in standard install directories:

- **Windows (PowerShell):**
  - Check `Get-Command figcraft-cli -ErrorAction SilentlyContinue`.
  - Fallback standard paths: `C:\Program Files\ArtCraft\FigCraft\figcraft-cli.exe` or `%LOCALAPPDATA%\Programs\ArtCraft\FigCraft\figcraft-cli.exe`.
- **macOS (zsh/bash):**
  - Check `command -v figcraft-cli`.
  - Fallback standard path: `/Applications/FigCraft.app/Contents/MacOS/figcraft-cli` or `/usr/local/bin/figcraft-cli`.
- **Linux (bash):**
  - Check `command -v figcraft-cli`.
  - Fallback standard paths: `/usr/local/bin/figcraft-cli`, `/usr/bin/figcraft-cli`, or `$HOME/.local/bin/figcraft-cli`.

If found, verify its version and supported commands:

```text
figcraft-cli --version
figcraft-cli mcp --help
```

Confirm the binary supports `mcp --automation-read-root <DIR> --automation-write-root <DIR>` (do **not** use deprecated `--attach` or `--control` flags).

---

## Step 2 — Stop & Ask Gate (Required Before Any System Change)

If `figcraft-cli` is missing, not on `PATH`, or if local MCP config needs updating:

1. **STOP and ask the user for explicit approval** before:
   - Downloading or installing FigCraft / `figcraft-cli`.
   - Modifying the user's OS `PATH` environment variable (Windows User PATH, `~/.zshrc`, or `~/.bashrc`).
   - Creating or overwriting any local MCP configuration file.
2. Present the exact command you plan to run and wait for confirmation.

### PATH Registration Guidance (Only After Approval)

- **Windows:** Append the detected FigCraft install directory (e.g., `C:\Program Files\ArtCraft\FigCraft`) to the User `PATH` environment variable so `mcp_config.json` can invoke `figcraft-cli` directly without hardcoded absolute paths.
- **macOS / Linux:** Create a symlink in `/usr/local/bin/figcraft-cli` (or `$HOME/.local/bin/figcraft-cli` if already on `PATH`).

---

## Step 3 — Verify Portable `mcp_config.json`

Confirm the plugin's `mcp_config.json` exposes both servers without hardcoded personal paths:

- **`figcraft-window` (Primary):** `figcraft-cli mcp --automation-read-root . --automation-write-root . --when-closed headless --timeout 300`
- **`figcraft-headless` (Secondary):** `figcraft-cli mcp --headless --automation-read-root . --automation-write-root . --timeout 300`

Explain to the user that `--when-closed headless` ensures MCP calls automatically fall back to a confined headless session if FigCraft desktop is closed, while routing directly to the live FigCraft window whenever the app is open and authorized.

---

## Step 4 — Manual In-App Authorization Checklist (User Action)

Guide the user to complete these exact steps inside the FigCraft desktop application:

1. Open **FigCraft** desktop.
2. Open **Preferences -> AI agents…** (or, on ArtCraft Launcher-managed builds where that menu entry is not exposed inside FigCraft, check the **ArtCraft Launcher** AI-MCP switch).
3. Enable **Let AI agents use this window**.
4. Confirm your project workspace folder (or your chosen agent root folder, e.g., `%USERPROFILE%\Documents\ArtCraft\Agents\FigCraft` on Windows or `~/Documents/ArtCraft/Agents/FigCraft` on macOS/Linux) is listed as an authorized agent folder matching `--automation-read-root` and `--automation-write-root`.
5. **Restart Antigravity** (or reload MCP servers) so the updated `PATH` and `figcraft-window` MCP tools connect cleanly.
6. *Headless Fallback Note:* If live-window authorization is not exposed on your current FigCraft build or FigCraft is closed, `figcraft-window` (`--when-closed headless`) and `figcraft-headless` automatically serve an isolated headless session confined to your automation roots; you can still open the saved `.figcraft` file directly in FigCraft desktop to inspect it.

---

## Step 5 — Connection Verification

Once the user confirms Step 4 is complete:

1. Call the MCP tool `agent_folders` (or `inspect_document` on a test file) via `figcraft-window`.
2. Report:
   - Detected OS and `figcraft-cli` version.
   - Whether `figcraft-cli` is reachable on `PATH`.
   - Whether live-window MCP responded cleanly or fell back to headless mode.
