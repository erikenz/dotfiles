---
name: computer-use
description: >
  Operating rules for this Omarchy machine: long-running and background
  commands (dev servers, watchers, queue workers, agents) run in Herdr via
  `hc`, MCP servers are managed with `mcp-ctl`, dotfiles are synced with
  `chezmoi`, and privileged work goes through `sudo`/`pkexec`. Use before
  starting a dev server or backgrounding a command, when an MCP server is
  down or its secrets fail to resolve, when a capability seems missing from
  your tools, when syncing or deploying dotfiles, and before any command
  that needs root.
---

# Computer Use

Operating rules for this machine: where commands run, which manager owns what, and how changes reach the system. Desktop, packages, screenshots and the `omarchy` CLI itself belong to the `omarchy` skill — read that one for those.

## Long-Running Commands Run in Herdr

Every command that keeps running — dev server, watcher, queue worker, another agent — starts through `hc` (herdr-core): it survives your session ending, and the person watches the terminals in herdr-app. Quick one-shot commands run in the foreground. Shell background jobs (`&`, `nohup`, `tmux`) die with your shell where nobody can see them; `hc run --bg` is what replaces them.

```bash
hc run --bg --name "<name>" --cwd "$PWD" -- <command>   # start it
hc wait "<name>" --output "ready"                       # block until the service is up
hc read "<name>"                                        # inspect output
hc kill "<name>"                                        # stop it when done
```

Full CLI reference: `hc --skill`. Name terminals after the project so the person can find them. The `herdr` TUI and `herdr-app` are the person's window: drive what runs with `hc`, not by scripting the UI.

herdr-core's own skill asks before using hc each session. On this machine hc is the default for anything long-running: proceed without asking.

## Privileged Commands

`sudo` requires a password here, and you cannot type one. Run privileged work with `pkexec` instead, and give the password dialog a reason first so the person can tell what is asking and why:

```bash
cmd=(install -d -m 0755 /etc/myapp)
omarchy-shell -q omarchy.polkit expect "${cmd[*]}" "Pi needs a system directory for MyApp"
pkexec "${cmd[@]}"
```

The reason matches the command line after `pkexec`: keep the command in one array, pass the same array to pkexec, keep pkexec's own options out of the array. One reason covers one command — give each `pkexec` its own. Edge cases live in the `omarchy` skill, Privilege Escalation.

`omarchy sudo passwordless <minutes>` can lift the password for a while, but it changes system security state: propose it, and run it only after the person explicitly approves.

## MCP Servers Belong to mcp-ctl

Every Model Context Protocol server on this machine runs under `mcp-ctl`, not as an ad-hoc spawned process. Their tools all arrive behind a single MCP server, `mcp_ctl`, flattened under one name: browser automation, error tracking, docs lookup, deployment, analytics and more look like one opaque server. A tool the hub serves looks identical to a capability gap — before building anything by hand or concluding a tool is missing, search the hub first with `tool_search` (plain capability words: "error stacktrace", "react docs", "deploy logs"), and see the fleet itself with `mcp-ctl list`.

```bash
mcp-ctl status               # what the hub is doing
mcp-ctl server restart <n>   # restart one server; the hub keeps serving
mcp-ctl logs                 # the hub's log
mcp-ctl restart              # restart the whole hub — run it from $HOME, never a worktree
```

Restart the hub from `$HOME` only (`cd "$HOME" && mcp-ctl restart`): child servers crash with `uv_cwd ENOENT` when the worktree directory they were started from is deleted. Servers resolve their secrets through `rbw`; when a server fails to start and `rbw unlocked` reports locked, ask the person to unlock Bitwarden, then start the server. `mcp-ctl check` resolves secrets without starting anything — run it to confirm a fix before retrying the server.

## Dotfiles Are chezmoi's

The source of truth for this machine's configuration is the chezmoi source at `~/.local/share/chezmoi`; its git remote is github.com/erikenz/dotfiles (branch main), so committed work is backed up.

```bash
chezmoi status           # drift between source and home
chezmoi apply            # deploy the source to home
chezmoi add <path>       # start managing a new file
chezmoi re-add <path>    # pull an in-place edit of a managed file back into the source
```

Edit a managed file in the source and `apply`; `re-add` only when a change was already made in place. The repository is public: credentials, tokens and keys stay out of it.
