# Omarchy Dotfiles

My personal, minimal dotfiles for [Omarchy](https://omarchy.org/), managed with [chezmoi](https://www.chezmoi.io/).

## Branches

- **`main`** — Omarchy setup (this branch).
- **`cachyos`** — archived CachyOS (Hyprland) + Termux setup from before the Omarchy switch. Use this branch on those machines:

```bash
chezmoi init --apply --branch cachyos https://github.com/erikenz/dotfiles.git
```

## Setup

```bash
chezmoi init --apply https://github.com/erikenz/dotfiles.git
```

Or run `bootstrap.sh`.

## What is managed

- Shell: `~/.bashrc`, `~/.bash_profile`, `~/.profile`, `~/.XCompose`
- Omarchy: `~/.config/omarchy` (shell layout, menu extensions, custom hooks, defaults; not plugins/branding/theme samples)
- Hyprland: `~/.config/hypr`
- Terminals and tools: Ghostty, tmux, starship, bottom, Zed, mise, fcitx5
- Git: `~/.config/git/config`, default app choices (`mimeapps.list`, `xdg-terminals.list`), GTK bookmarks, fontconfig
- Coding agents: Pi (`~/.pi/agent`), T3 Code user settings (`~/.t3/userdata`), Gemini/Antigravity settings, `~/.agents/AGENTS.md`, opencode config, herdr / herdr-app config

Secrets, auth files, sessions, logs, caches, browser data, nested git plugin checkouts, SQLite databases, and Omarchy-generated packaging defaults are ignored in `.chezmoiignore`.

Omarchy itself manages its base packages and defaults; this repository only tracks personal overrides.
