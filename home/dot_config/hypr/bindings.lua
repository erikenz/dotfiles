-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable only the preinstalled app/webapp bindings, set this in the same
-- place in ~/.config/hypr/hyprland.lua:
--   omarchy_preinstalled_bindings = false

-- Add a new binding. xdg-terminal-exec opens the default terminal.
-- o.bind("SUPER + SHIFT + R", "SSH", "xdg-terminal-exec -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

hl.bind("CTRL + SHIFT + 2", hl.dsp.global("com.t3tools.T3Code:capture-window"))

-- Removed app bindings: ChatGPT and Grok.
hl.unbind("SUPER + SHIFT + A")
hl.unbind("SUPER + SHIFT + ALT + A")

-- Gmail web app replaces the removed HEY email web app.
o.rebind("SUPER + SHIFT + E", "Gmail", { webapp = "https://mail.google.com/", focus = true })
o.rebind("SUPER + SHIFT + ALT + E", "New email", {
  webapp = "https://mail.google.com/mail/?view=cm&fs=1&tf=1",
  focus = true,
})

-- Spotify web app was removed; use Lounge Music for the Music key instead.
o.rebind("SUPER + SHIFT + M", "Music", {
  launch = "env -u ELECTRON_RUN_AS_NODE /home/erikzen/Applications/lounge-music-x86_64.AppImage --no-sandbox",
  focus = "Lounge Music",
})

-- Ported app launchers from the old Hyprland config (launch-or-focus).
o.bind("SUPER + CTRL + SHIFT + M", "Prism Launcher", {
  launch = "prismlauncher",
  focus = "prismlauncher",
})
-- S was Google Maps; this replaces it with Steam.
o.rebind("SUPER + SHIFT + S", "Steam", {
  launch = "steam -pipewire",
  focus = "steam",
})
-- Swapped T3 Code onto the old T3 chord and Activity onto the previous T3 chord.
o.rebind("SUPER + SHIFT + T", "T3 Code", {
  launch = "gtk-launch t3code",
  focus = "t3code",
})
o.rebind("SUPER + CTRL + SHIFT + T", "Activity", { tui = "btm" })
o.bind("SUPER + SHIFT + R", "Chromium (debug)", {
  launch = "chromium --remote-debugging-port=9222 --no-first-run --no-default-browser-check",
  focus = "chromium",
})

-- Discord on Vesktop, lazydocker on SUPER + CTRL + SHIFT + D.
o.bind("SUPER + SHIFT + D", "Discord", {
  launch = "vesktop",
  focus = "vesktop",
})
o.bind("SUPER + CTRL + SHIFT + D", "Docker", { tui = "omarchy-launch-docker-tui" })

-- >>> filemanager-switch >>>
-- File manager keys follow the choice made in Omarchroma (Settings, f).
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + SHIFT + F", "File manager", "hyprchroma file-manager open")
hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)", "hyprchroma file-manager open --cwd")
-- <<< filemanager-switch <<<
