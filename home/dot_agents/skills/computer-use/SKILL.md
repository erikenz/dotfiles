---
name: computer-use
description: "Run dev servers, watchers, and every long-running command in Herdr (via the `hc` CLI) — before reaching for `&`, nohup, or tmux; also inspect/control the Hyprland & Noctalia desktop (windows, screenshots, clipboard, packages), sync dotfiles with chezmoi, recover MCP servers with mcp-ctl, run scoped tests, and launch Chrome DevTools. Trigger when about to start a dev server, watcher, or any long-running or interactive process, when tempted to background a command, when managing dotfiles, diagnosing MCP errors, running tests, debugging web or native UIs, or interacting with desktop windows/clipboard."
---

# Computer Use & Machine Rules

Operating reference for background services, local development, and system resources on this machine.

## Dev Servers & Background Services (`hc` / `herdr-core`)

Every command that keeps running — dev server, watcher, tail, queue worker, agent — starts in **Herdr** (`herdr-core` via the `hc` CLI; desktop UI is `herdr-app`), not as a shell background job. Herdr terminals survive your exit and the user can watch and attach to them; a `&` job dies with your shell and nobody can see it. Before writing a command, decide where it runs: still-running → `hc run --bg` (see below); quick one-shot → plain foreground call. On this machine hc is the default for long-running commands — proceed with it without asking first, even though the `herdr-core` skill suggests confirming with the user.

### Background Execution & Orchestration (`hc`)

`hc` runs headlessly against `herdr-core` without stealing desktop focus from `herdr-app` (works identically inside or outside Herdr terminals):
- **Standard lifecycle**:
  1. Launch a background service or long-running command (add `--outlive-parent` if it should keep running after the calling agent exits):
     ```bash
     hc run --bg --outlive-parent --name "<project-name>" --cwd "$PWD" -- <command>
     ```
  2. List running terminals and check status:
     ```bash
     hc ls --table
     ```
  3. Inspect output or wait for readiness:
     ```bash
     hc read "<project-name>"
     hc wait "<project-name>" --output "ready"
     ```
  4. Send input or interrupt:
     ```bash
     hc send "<project-name>" "<text>"
     hc interrupt "<project-name>"
     ```
  5. Graceful teardown when done:
     ```bash
     hc kill "<project-name>"
     ```
- **Need full CLI reference?** Run `hc --skill` (for `herdr-core`) or `herdr-app --skill` (for window/layout/space commands).
- **Long-running means Herdr**: `hc run --bg` is the way a server or service starts. Shell background jobs (`&`), `nohup`, and `tmux` are never substitutes for it.

## Resource Safety & Freezing Prevention

Hardware resources have practical limits:
- **Server Concurrency**: Run at most one full-stack dev stack at a time.
- **Workload Separation**: Never run heavy compilations, test suites, or container builds concurrently with a heavy dev server to avoid swap thrashing.
- **Targeted Process Control**: Stop services via `hc kill`, `docker compose`, or exact PID. Never run broad process killers (`pkill -f node`, `killall`).

## Dotfiles (`chezmoi`)

The local filesystem is the source of truth for configuration.
- **Status check**: `chezmoi status`
- **Sync changes**: Run `chezmoi re-add <path>` for modified tracked files, or `chezmoi add <path>` for new files.
- **Secrets & credentials**: The dotfiles repository is public on GitHub. Never sync credentials, tokens, cookies, or private keys. Add sensitive file patterns to `~/.local/share/chezmoi/.chezmoiignore`.

## MCP Servers (`mcp-ctl`)

Orchestrate all Model Context Protocol servers via `mcp-ctl`:
- **Health check**: `mcp-ctl status` (shows running vs. `Idle` servers)
- **Single-server recovery**: `mcp-ctl server start <name>` or `mcp-ctl server restart <name>` (e.g., `context7`, `dokploy`)
- **Full hub restart**: Always run from `$HOME` (`cd "$HOME" && mcp-ctl restart`, or `mcp-ctl up`) — never restart the hub from a temporary git worktree, or child Node.js servers will crash with `uv_cwd ENOENT` once that directory is deleted.
- **Bitwarden-backed servers**: Servers like `context7` and `dokploy` resolve secrets via `rbw`; if `rbw` is locked at boot/restart, unlock Bitwarden and run `mcp-ctl server start <name>`.
- **View logs**: `mcp-ctl logs`
Never spawn unmanaged ad-hoc MCP server processes.

## Scoped Testing

Keep test runs tightly scoped to avoid machine freezes and slow feedback:
- Target only files covering modified code (by exact path, `-t <pattern>`, or project filter).
- Avoid full repository test suites unless explicitly requested by the user.

## Browser Testing (`chrome-devtools`)

Drive web applications using the `chrome-devtools` MCP server against port 9222:
- Launch debug browser if not running:
  ```bash
  gtk-launch chromium-debug
  ```
  Fallback (started in Herdr like every long-running process):
  ```bash
  hc run --bg --name chromium-debug -- chromium --remote-debugging-port=9222 --no-first-run --no-default-browser-check
  ```
- Verify endpoint health before DevTools calls:
  ```bash
  curl -s http://127.0.0.1:9222/json/version
  ```

## Desktop & Hyprland

This machine runs **Hyprland (Lua config at `~/.config/hypr/hyprland.lua`) + Noctalia** on CachyOS (Arch Linux).

- **Window & monitor inspection**:
  - `hyprctl monitors -j` (displays & active workspaces: `eDP-1` / `HDMI-A-1`)
  - `hyprctl clients -j` (all windows, classes, workspaces, geometry)
  - `hyprctl activewindow -j` (currently focused window)
  - After editing `~/.config/hypr/**`, run `hyprctl reload && hyprctl configerrors` to verify 0 errors.
- **Visual self-verification (non-interactive screenshots)**:
  - Capture the active window directly to a file (and inspect it with your image viewer tool instead of asking the user):
    ```bash
    grim -g "$(hyprctl activewindow -j | jq -r '"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"')" /tmp/active-window.png
    ```
  - Capture a specific window by class (from `hyprctl clients -j`) or a full output with `grim -o eDP-1 /tmp/screen.png`.
- **Clipboard handoff**:
  - Put text/commands/URLs on the Wayland clipboard with `printf '%s' "..." | wl-copy` (read with `wl-paste`) so the user can paste immediately.
- **Shell, audio & media controls**:
  - Noctalia CLI: `noctalia msg --help` (themes, notifications, panels, screenshots, templates).
  - Audio / media: `wpctl` (PipeWire volume/mute) and `playerctl` (playback status/control).
- **Packages & interactive `sudo`**:
  - Prefer `shelly` for Arch/AUR/Flatpak installs (`shelly install standard <pkg>` / `shelly install aur <pkg>`).
  - `sudo` is not passwordless — for commands needing a password or interactive prompts, open a visible Herdr pane (e.g., `herdr-app do terminal.open ...`) so the user can authenticate directly.
