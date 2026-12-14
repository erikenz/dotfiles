local mainMod = "SUPER"
local noctCall = "noctalia msg "
local launchPrefix = "uwsm app -- "
local binDir = (os.getenv("HOME") or "") .. "/.config/hypr/bin/"

---------------------------
---- WINDOW MANAGEMENT ----
---------------------------

-- Window manipulation
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("hyprctl kill"), { desc = "Kill active window" })
hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { desc = "Close active window" })
hl.bind(mainMod .. " + ALT + Space", hl.dsp.window.float({ action = "toggle" }), { desc = "Toggle floating" })
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen(), { desc = "Toggle fullscreen" })
hl.bind(mainMod .. " + backslash", hl.dsp.layout("togglesplit"), { desc = "Toggle split layout" })

-- Change focus (Vim style)
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }), { desc = "Focus window left" })
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }), { desc = "Focus window right" })
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }), { desc = "Focus window up" })
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }), { desc = "Focus window down" })
hl.bind("ALT + Tab", hl.dsp.window.cycle_next(), { desc = "Cycle windows" })

-- Move active window around workspaces & monitors (Vim style)
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }), { desc = "Move window left" })
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r" }), { desc = "Move window right" })
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }), { desc = "Move window up" })
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }), { desc = "Move window down" })
hl.bind(mainMod .. " + CONTROL + SHIFT + L", hl.dsp.window.move({ workspace = "m+1" }),
    { desc = "Move window to next workspace" })
hl.bind(mainMod .. " + CONTROL + SHIFT + H", hl.dsp.window.move({ workspace = "m-1" }),
    { desc = "Move window to previous workspace" })
hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ monitor = MONITOR1 }), { desc = "Move window to monitor 1" })
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ monitor = MONITOR2 }), { desc = "Move window to monitor 2" })
-- Move workspace to adjacent monitor
hl.bind(mainMod .. " + CTRL + ALT + H", hl.dsp.workspace.move({ monitor = "l" }),
    { desc = "Move workspace to left monitor" })
hl.bind(mainMod .. " + CTRL + ALT + L", hl.dsp.workspace.move({ monitor = "r" }),
    { desc = "Move workspace to right monitor" })
hl.bind(mainMod .. " + SHIFT + mouse_up", hl.dsp.window.move({ monitor = "+1" }),
    { desc = "Move window to next monitor" })
hl.bind(mainMod .. " + SHIFT + mouse_down", hl.dsp.window.move({ monitor = "-1" }),
    { desc = "Move window to previous monitor" })

-- Keyboard-driven window resizing (Vim style)
hl.bind(mainMod .. " + ALT + H", hl.dsp.window.resize({ x = -20, y = 0, relative = true }),
    { repeating = true, desc = "Resize window left" })
hl.bind(mainMod .. " + ALT + L", hl.dsp.window.resize({ x = 20, y = 0, relative = true }),
    { repeating = true, desc = "Resize window right" })
hl.bind(mainMod .. " + ALT + K", hl.dsp.window.resize({ x = 0, y = -20, relative = true }),
    { repeating = true, desc = "Resize window up" })
hl.bind(mainMod .. " + ALT + J", hl.dsp.window.resize({ x = 0, y = 20, relative = true }),
    { repeating = true, desc = "Resize window down" })

-- Move & resize with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { desc = "Drag window with mouse" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { desc = "Resize window with mouse" })

-- Advanced tiling & layout controls
hl.bind(mainMod .. " + O", function()
    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
    hl.dispatch(hl.dsp.window.pin())
end, { desc = "Pop window out (float & pin)" })
hl.bind(mainMod .. " + ALT + F", hl.dsp.window.fullscreen({ mode = 1 }), { desc = "Fullscreen (maximize)" })
hl.bind(mainMod .. " + CONTROL + F", hl.dsp.window.fullscreen_state({ internal = 0, client = 2 }),
    { desc = "Toggle fullscreen state (client)" })

-- Tabbed window groups (Vim-style tabs)
hl.bind(mainMod .. " + ALT + G", hl.dsp.group.toggle(), { desc = "Toggle tabbed window group" })
hl.bind(mainMod .. " + bracketleft", hl.dsp.group.prev(), { desc = "Previous tab in group" })
hl.bind(mainMod .. " + bracketright", hl.dsp.group.next(), { desc = "Next tab in group" })

------------------
---- LAUNCHER ----
------------------

-- Core app launchers
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(launchPrefix .. TERMINAL), { desc = "Launch terminal" })
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(launchPrefix .. CALCULATOR), { desc = "Open calculator" })
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(launchPrefix .. BROWSER), { desc = "Open browser" })
hl.bind(mainMod .. " + CONTROL + SHIFT + W", hl.dsp.exec_cmd(launchPrefix .. "zen-browser"),
    { desc = "Open Zen Browser" })

-- Noctalia UI launchers
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd(noctCall .. "settings-toggle"), { desc = "Toggle settings panel" })
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center"), { desc = "Toggle control center" })
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher"), { desc = "Open app launcher" })
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher /emo"), { desc = "Open emoji picker" })
hl.bind(mainMod .. " + CONTROL + Escape", hl.dsp.exec_cmd(noctCall .. "panel-toggle session"),
    { desc = "Open session menu" })

-- Previous workspace
hl.bind(mainMod .. " + Tab", hl.dsp.focus({ workspace = "previous" }), { desc = "Focus previous workspace" })


-- Omarchy-style app launchers
hl.bind(mainMod .. " + ALT + Return",
    hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. ' -e bash -c "tmux attach || tmux new -s Work"'),
    { desc = "Terminal with tmux session" })
hl.bind(mainMod .. " + SHIFT + ALT + B", hl.dsp.exec_cmd(launchPrefix .. BROWSER .. " --private-window"),
    { desc = "Open private browser window" })
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd(binDir .. "launch-or-focus ferdium 'uwsm app -- ferdium'"),
    { desc = "Open Ferdium" })
hl.bind("XF86Calculator", hl.dsp.exec_cmd(launchPrefix .. CALCULATOR), { desc = "Open calculator" })

-- User custom app launchers (using launch-or-focus)
hl.bind(mainMod .. " + SHIFT + M",
    hl.dsp.exec_cmd(binDir .. "launch-or-focus com.loungemusic.app 'gtk-launch com.loungemusic.app'"),
    { desc = "Open Lounge Music (YouTube Music)" })
hl.bind(mainMod .. " + CONTROL + SHIFT + M",
    hl.dsp.exec_cmd(binDir .. "launch-or-focus prismlauncher 'uwsm app -- prismlauncher'"),
    { desc = "Open Prism Launcher" })
hl.bind(mainMod .. " + SHIFT + ALT + M", hl.dsp.exec_cmd(binDir .. "launch-or-focus-tui cliamp"),
    { desc = "Open cliamp (TUI music player)" })
hl.bind(mainMod .. " + CONTROL + SHIFT + D", hl.dsp.exec_cmd(binDir .. "launch-or-focus-tui lazydocker"),
    { desc = "Open lazydocker (TUI)" })
hl.bind(mainMod .. " + SHIFT + Escape", hl.dsp.exec_cmd(binDir .. "launch-or-focus-tui btm"),
    { desc = "Open bottom (TUI)" })
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd(binDir .. "launch-or-focus vesktop 'uwsm app -- vesktop'"),
    { desc = "Open Vesktop (Discord)" })
hl.bind(mainMod .. " + SHIFT + O", hl.dsp.exec_cmd(binDir .. "launch-or-focus obsidian 'uwsm app -- obsidian'"),
    { desc = "Open Obsidian" })
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(binDir .. "launch-or-focus steam 'uwsm app -- steam -pipewire'"),
    { desc = "Open Steam" })
hl.bind(mainMod .. " + CONTROL + SHIFT + S",
    hl.dsp.exec_cmd(binDir .. "launch-or-focus stremio 'uwsm app -- stremio'"),
    { desc = "Open Stremio" })
hl.bind(mainMod .. " + SHIFT + Z", hl.dsp.exec_cmd("uwsm app -- zeditor"), { desc = "Open Zed editor" })
hl.bind(mainMod .. " + CONTROL + SHIFT + Z",
    hl.dsp.exec_cmd(binDir .. "launch-or-focus delta 'uwsm app -- delta open'"),
    { desc = "Open Delta" })
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " -e " .. EDITOR), { desc = "Open Neovim" })
hl.bind(mainMod .. " + SHIFT + T",
    hl.dsp.exec_cmd(binDir .. "launch-or-focus t3code 'uwsm app -- t3code'"),
    { desc = "Open T3 Code" })
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("uwsm app -- bitwarden-desktop"), { desc = "Open Bitwarden" })

-- Android emulator: focus the AVD window if it is running, otherwise boot it (workspace 4).
-- The AVD name must match the one in ~/.config/fish/aliases.fish (`emu`).
local ANDROID_AVD = "Pixel_8_API_35"
hl.bind(mainMod .. " + ALT + A",
    hl.dsp.exec_cmd(binDir ..
        "launch-or-focus --match-title 'Android Emulator' 'emulator -avd " .. ANDROID_AVD .. "'"),
    { desc = "Focus or start the Android emulator" })

-- Chromium Debug launcher
hl.bind(mainMod .. " + SHIFT + R",
    hl.dsp.exec_cmd(binDir ..
        "launch-or-focus chromium 'uwsm app -- chromium --remote-debugging-port=9222 --no-first-run --no-default-browser-check'"),
    { desc = "Open Chromium (debug port 9222)" })

-- User webapp launchers
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(binDir .. "launch-webapp 'https://gemini.google.com/app'"),
    { desc = "Open Gemini webapp" })
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd(binDir .. "launch-webapp 'https://calendar.google.com'"),
    { desc = "Open Google Calendar" })
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(binDir .. "launch-or-focus-tui yazi"),
    { desc = "Open file manager (Yazi)" })
hl.bind(mainMod .. " + CONTROL + SHIFT + E", hl.dsp.exec_cmd(binDir .. "launch-webapp 'https://mail.google.com'"),
    { desc = "Open Gmail" })
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd(binDir .. "launch-webapp 'https://x.com/'"),
    { desc = "Open X (Twitter)" })

---------------------------
---- HARDWARE CONTROLS ----
---------------------------

-- Audio (physical keys)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "volume-up"),
    { locked = true, repeating = true, desc = "Volume up" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "volume-down"),
    { locked = true, repeating = true, desc = "Volume down" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(noctCall .. "volume-mute"), { locked = true, desc = "Mute volume" })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(noctCall .. "mic-mute"), { locked = true, desc = "Mute microphone" })

-- Audio (keyboard shortcuts)
hl.bind(mainMod .. " + CONTROL + equal", hl.dsp.exec_cmd(noctCall .. "volume-up"),
    { locked = true, repeating = true, desc = "Volume up" })
hl.bind(mainMod .. " + CONTROL + minus", hl.dsp.exec_cmd(noctCall .. "volume-down"),
    { locked = true, repeating = true, desc = "Volume down" })
hl.bind(mainMod .. " + ALT + equal", hl.dsp.exec_cmd(binDir .. "ytm-volume up"),
    { locked = true, repeating = true, desc = "Lounge Music volume up" })
hl.bind(mainMod .. " + ALT + minus", hl.dsp.exec_cmd(binDir .. "ytm-volume down"),
    { locked = true, repeating = true, desc = "Lounge Music volume down" })

-- Media playback (physical keys)
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true, desc = "Toggle play/pause" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true, desc = "Toggle play/pause" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(noctCall .. "media next"), { locked = true, desc = "Next track" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true, desc = "Previous track" })

-- Media playback (keyboard shortcuts)
hl.bind(mainMod .. " + CONTROL + backslash", hl.dsp.exec_cmd(noctCall .. "media toggle"),
    { locked = true, desc = "Toggle play/pause" })
hl.bind(mainMod .. " + CONTROL + SHIFT + equal", hl.dsp.exec_cmd(noctCall .. "media next"),
    { locked = true, desc = "Next track" })
hl.bind(mainMod .. " + CONTROL + SHIFT + minus", hl.dsp.exec_cmd(noctCall .. "media previous"),
    { locked = true, desc = "Previous track" })

-- Screen brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(noctCall .. "brightness-up"),
    { locked = true, repeating = true, desc = "Brightness up" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(noctCall .. "brightness-down"),
    { locked = true, repeating = true, desc = "Brightness down" })

-- G600 mouse binds
hl.bind("XF86Launch7", hl.dsp.exec_cmd(binDir .. "ytm-volume down"),
    { locked = true, repeating = true, desc = "Lounge Music volume down (G600 G12)" })
hl.bind("XF86Launch9", hl.dsp.exec_cmd(binDir .. "ytm-volume up"),
    { locked = true, repeating = true, desc = "Lounge Music volume up (G600 G14)" })
hl.bind("F19", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%-"), { desc = "Volume down (G600)" })
hl.bind("XF86TouchpadToggle", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"),
    { desc = "Volume up (G600)" })
hl.bind("XF86TouchpadOn", hl.dsp.exec_cmd("playerctl previous"), { desc = "Previous track (G600)" })
hl.bind("XF86TouchpadOff", hl.dsp.exec_cmd("playerctl play-pause"), { desc = "Play/pause (G600)" })
hl.bind("F24", hl.dsp.exec_cmd("playerctl next"), { desc = "Next track (G600)" })

-------------------
---- UTILITIES ----
-------------------

-- Screen capture
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("hyprpicker -a -n"), { desc = "Pick color (hyprpicker)" })
hl.bind("Print", hl.dsp.exec_cmd(noctCall .. "screenshot-region"), { desc = "Screenshot region" })
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(noctCall .. "screenshot-fullscreen"), { desc = "Screenshot fullscreen" })
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(noctCall .. "screenshot-fullscreen"),
    { desc = "Screenshot fullscreen (60% friendly)" })
hl.bind(mainMod .. " + ALT + S", hl.dsp.exec_cmd(noctCall .. "screenshot-region"),
    { desc = "Screenshot region (60% friendly)" })
hl.bind(mainMod .. " + CONTROL + ALT + S", hl.dsp.exec_cmd(noctCall .. "screenshot-region --annotate"),
    { desc = "Screenshot region + annotate (60% friendly)" })

-- Clipboard
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(noctCall .. "panel-toggle clipboard"), { desc = "Open clipboard" })

-- Notifications
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center notifications"),
    { desc = "Open notifications" })

-- Pot translator
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("curl -s \"127.0.0.1:60828/show_window\" || uwsm app -- pot"),
    { desc = "Open Pot translator" })
hl.bind(mainMod .. " + ALT + P", hl.dsp.exec_cmd(binDir .. "hypr-ocr"),
    { desc = "OCR region to clipboard (Tesseract)" })

hl.bind(mainMod .. " + CONTROL + SHIFT + T", hl.dsp.exec_cmd(binDir .. 'launch-or-focus herdr-app "uwsm app -- /home/erikzen/.local/bin/herdr-app"'),
    { desc = "Open or focus Herdr" })
hl.bind(mainMod .. " + CONTROL + ALT + T", hl.dsp.exec_cmd(binDir .. "hypr-translate"),
    { desc = "Translate selection" })

-- Zoom
local function zoomfunction(value)
    local zoomvalue = hl.get_config("cursor:zoom_factor")
    if (zoomvalue + value) > 3.0 then
        hl.config({ cursor = { zoom_factor = 3.0 } })
    elseif (zoomvalue + value) < 1.0 then
        hl.config({ cursor = { zoom_factor = 1.0 } })
    else
        hl.config({ cursor = { zoom_factor = zoomvalue + value } })
    end
end
hl.bind(mainMod .. " + Minus", function() zoomfunction(-0.3) end, { repeating = true, desc = "Zoom out" })
hl.bind(mainMod .. " + Equal", function() zoomfunction(0.3) end, { repeating = true, desc = "Zoom in" })

-------------------------------
---- WORKSPACES & MONITORS ----
-------------------------------

-- Focus on workspace (absolute, per-monitor)
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { desc = "Focus workspace " .. i })
end
hl.bind(mainMod .. " + G", hl.dsp.focus({ workspace = "name:gaming" }), { desc = "Focus gaming workspace" })

-- Focus on monitors
hl.bind(mainMod .. " + CONTROL + 1", hl.dsp.focus({ monitor = MONITOR1 }), { desc = "Focus monitor 1" })
hl.bind(mainMod .. " + CONTROL + 2", hl.dsp.focus({ monitor = MONITOR2 }), { desc = "Focus monitor 2" })
hl.bind(mainMod .. " + CONTROL + 3", hl.dsp.focus({ monitor = MONITOR3 }), { desc = "Focus monitor 3" })
hl.bind(mainMod .. " + ALT + Tab", hl.dsp.focus({ monitor = "+1" }), { desc = "Cycle monitor focus" })

-- Move window to workspace (absolute)
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + SHIFT + CONTROL + " .. key, hl.dsp.window.move({ workspace = i }),
        { desc = "Move window to workspace " .. i })
end
hl.bind(mainMod .. " + SHIFT + CONTROL + G", hl.dsp.window.move({ workspace = "name:gaming" }),
    { desc = "Move window to gaming workspace" })

-- Move window to workspace silently (stay on current workspace)
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + SHIFT + ALT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }),
        { desc = "Move window to workspace " .. i .. " (silent)" })
end
hl.bind(mainMod .. " + SHIFT + ALT + G", hl.dsp.window.move({ workspace = "name:gaming", follow = false }),
    { desc = "Move window to gaming workspace (silent)" })

-- Navigate adjacent workspaces on current monitor (Vim style)
hl.bind(mainMod .. " + CONTROL + L", hl.dsp.focus({ workspace = "m+1" }), { desc = "Focus next workspace" })
hl.bind(mainMod .. " + CONTROL + H", hl.dsp.focus({ workspace = "m-1" }), { desc = "Focus previous workspace" })
hl.bind(mainMod .. " + CONTROL + J", hl.dsp.focus({ workspace = "emptym" }), { desc = "Focus empty workspace" })

-- Scroll through workspaces & monitors
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "m+1" }), { desc = "Focus next workspace (scroll)" })
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "m-1" }), { desc = "Focus previous workspace (scroll)" })
hl.bind(mainMod .. " + CONTROL + mouse_up", hl.dsp.focus({ workspace = "m+1" }),
    { desc = "Focus next workspace (scroll)" })
hl.bind(mainMod .. " + CONTROL + mouse_down", hl.dsp.focus({ workspace = "m-1" }),
    { desc = "Focus previous workspace (scroll)" })

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + grave", hl.dsp.workspace.toggle_special(), { desc = "Toggle scratchpad" })

------------------------------------------------
---- DICTATION, MOUSE-FREE & MODAL SUBMAPS -----
------------------------------------------------

-- Dictation (Voxtype)
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("voxtype record toggle"), { desc = "Toggle voice dictation (Voxtype)" })
hl.bind(mainMod .. " + ALT + D", hl.dsp.exec_cmd("voxtype record cancel"), { desc = "Cancel voice dictation (Voxtype)" })

-- Noctalia keyboard utilities (window switcher, notifications, active-window capture)
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(noctCall .. "window-switcher"), { desc = "Open window switcher" })
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(noctCall .. "notification-invoke-latest"),
    { desc = "Invoke latest notification" })
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd(noctCall .. "notification-clear-active"),
    { desc = "Dismiss active notifications" })
hl.bind(mainMod .. " + SHIFT + Print", hl.dsp.exec_cmd(noctCall .. "screenshot-window"),
    { desc = "Screenshot active window" })

-- Keyboard mouse pointer jump (wl-kbptr)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("wl-kbptr"), { desc = "Jump pointer (wl-kbptr grid)" })
hl.bind(mainMod .. " + ALT + M",
    hl.dsp.exec_cmd("wl-kbptr -o modes=floating,click -o mode_floating.source=detect"),
    { desc = "Auto-detect & click UI element (wl-kbptr)" })

-- Cursor submap: nudge, click, and scroll without touching the mouse (Escape / Return / Q to exit)
hl.bind(mainMod .. " + CONTROL + M", function()
    hl.exec_cmd(noctCall .. "osd-show pointer-mode cursor")
    hl.dispatch(hl.dsp.submap("cursor"))
end, { desc = "Enter keyboard cursor mode" })

hl.define_submap("cursor", function()
    hl.bind("A", function()
        hl.dispatch(hl.dsp.submap("reset"))
        hl.exec_cmd("wl-kbptr && hyprctl dispatch 'hl.dsp.submap(\"cursor\")'")
    end, { desc = "Jump cursor with wl-kbptr" })

    -- Fine cursor nudge
    hl.bind("H", hl.dsp.exec_cmd("ydotool mousemove -x -15 -y 0"), { repeating = true, desc = "Move cursor left" })
    hl.bind("J", hl.dsp.exec_cmd("ydotool mousemove -x 0 -y 15"), { repeating = true, desc = "Move cursor down" })
    hl.bind("K", hl.dsp.exec_cmd("ydotool mousemove -x 0 -y -15"), { repeating = true, desc = "Move cursor up" })
    hl.bind("L", hl.dsp.exec_cmd("ydotool mousemove -x 15 -y 0"), { repeating = true, desc = "Move cursor right" })

    -- Fast cursor nudge
    hl.bind("SHIFT + H", hl.dsp.exec_cmd("ydotool mousemove -x -60 -y 0"),
        { repeating = true, desc = "Move cursor left (fast)" })
    hl.bind("SHIFT + J", hl.dsp.exec_cmd("ydotool mousemove -x 0 -y 60"),
        { repeating = true, desc = "Move cursor down (fast)" })
    hl.bind("SHIFT + K", hl.dsp.exec_cmd("ydotool mousemove -x 0 -y -60"),
        { repeating = true, desc = "Move cursor up (fast)" })
    hl.bind("SHIFT + L", hl.dsp.exec_cmd("ydotool mousemove -x 60 -y 0"),
        { repeating = true, desc = "Move cursor right (fast)" })

    -- Mouse clicks (0xC0 = left, 0xC1 = right, 0xC2 = middle)
    hl.bind("F", hl.dsp.exec_cmd("ydotool click 0xC0"), { desc = "Left click" })
    hl.bind("D", hl.dsp.exec_cmd("ydotool click 0xC1"), { desc = "Right click" })
    hl.bind("S", hl.dsp.exec_cmd("ydotool click 0xC2"), { desc = "Middle click" })

    -- Mouse wheel scrolling
    hl.bind("U", hl.dsp.exec_cmd("ydotool mousemove -w -- 0 3"), { repeating = true, desc = "Scroll up" })
    hl.bind("I", hl.dsp.exec_cmd("ydotool mousemove -w -- 0 -3"), { repeating = true, desc = "Scroll down" })
    hl.bind("E", hl.dsp.exec_cmd("ydotool mousemove -w -- 0 -2"), { repeating = true, desc = "Scroll down (fine)" })
    hl.bind("Y", hl.dsp.exec_cmd("ydotool mousemove -w -- 0 2"), { repeating = true, desc = "Scroll up (fine)" })

    hl.bind("Escape", hl.dsp.submap("reset"), { desc = "Exit cursor mode" })
    hl.bind("Return", hl.dsp.submap("reset"), { desc = "Exit cursor mode" })
    hl.bind("Q", hl.dsp.submap("reset"), { desc = "Exit cursor mode" })
end)

-- Media & Audio submap: replaces G600 thumb grid (Escape / Return / Q to exit)
hl.bind(mainMod .. " + B", hl.dsp.submap("media"), { desc = "Enter audio/media submap" })

hl.define_submap("media", function()
    hl.bind("K", hl.dsp.exec_cmd(noctCall .. "volume-up"), { repeating = true, desc = "Volume up" })
    hl.bind("J", hl.dsp.exec_cmd(noctCall .. "volume-down"), { repeating = true, desc = "Volume down" })
    hl.bind("Equal", hl.dsp.exec_cmd(noctCall .. "volume-up"), { repeating = true, desc = "Volume up" })
    hl.bind("Minus", hl.dsp.exec_cmd(noctCall .. "volume-down"), { repeating = true, desc = "Volume down" })
    hl.bind("U", hl.dsp.exec_cmd(binDir .. "ytm-volume up"), { repeating = true, desc = "Lounge Music volume up" })
    hl.bind("D", hl.dsp.exec_cmd(binDir .. "ytm-volume down"), { repeating = true, desc = "Lounge Music volume down" })
    hl.bind("Space", hl.dsp.exec_cmd(noctCall .. "media toggle"), { desc = "Play/pause" })
    hl.bind("P", hl.dsp.exec_cmd(noctCall .. "media toggle"), { desc = "Play/pause" })
    hl.bind("L", hl.dsp.exec_cmd(noctCall .. "media next"), { desc = "Next track" })
    hl.bind("H", hl.dsp.exec_cmd(noctCall .. "media previous"), { desc = "Previous track" })
    hl.bind("M", hl.dsp.exec_cmd(noctCall .. "volume-mute"), { desc = "Mute output" })
    hl.bind("C", hl.dsp.exec_cmd(noctCall .. "mic-mute"), { desc = "Mute microphone" })
    hl.bind("A", function()
        hl.exec_cmd(noctCall .. "panel-toggle control-center audio")
        hl.dispatch(hl.dsp.submap("reset"))
    end, { desc = "Open audio control center" })

    hl.bind("Escape", hl.dsp.submap("reset"), { desc = "Exit media submap" })
    hl.bind("Return", hl.dsp.submap("reset"), { desc = "Exit media submap" })
    hl.bind("Q", hl.dsp.submap("reset"), { desc = "Exit media submap" })
end)

-- App-jump submap (auto-resets after one key): single-tap launch-or-focus for daily apps
hl.bind(mainMod .. " + R", hl.dsp.submap("apps"), { desc = "Open app-jump submap" })

hl.define_submap("apps", "reset", function()
    hl.bind("H", hl.dsp.exec_cmd(binDir .. 'launch-or-focus herdr-app "uwsm app -- /home/erikzen/.local/bin/herdr-app"'),
        { desc = "Focus/open Herdr" })
    hl.bind("T", hl.dsp.exec_cmd(binDir .. "launch-or-focus t3code 'uwsm app -- t3code'"),
        { desc = "Focus/open T3 Code" })
    hl.bind("G", hl.dsp.exec_cmd(binDir .. "launch-or-focus com.mitchellh.ghostty 'uwsm app -- ghostty'"),
        { desc = "Focus/open Ghostty" })
    hl.bind("F", hl.dsp.exec_cmd(binDir .. "launch-or-focus ferdium 'uwsm app -- ferdium'"),
        { desc = "Focus/open Ferdium" })
    hl.bind("D", hl.dsp.exec_cmd(binDir .. "launch-or-focus vesktop 'uwsm app -- vesktop'"),
        { desc = "Focus/open Vesktop" })
    hl.bind("M", hl.dsp.exec_cmd(binDir .. "launch-or-focus com.loungemusic.app 'gtk-launch com.loungemusic.app'"),
        { desc = "Focus/open Lounge Music" })
    hl.bind("S", hl.dsp.exec_cmd(binDir .. "launch-or-focus stremio 'uwsm app -- stremio'"),
        { desc = "Focus/open Stremio" })
    hl.bind("W", hl.dsp.exec_cmd(binDir .. "launch-or-focus watchdeck 'uwsm app -- watchdeck'"),
        { desc = "Focus/open WatchDeck" })
    hl.bind("Z", hl.dsp.exec_cmd(binDir .. "launch-or-focus dev.zed.Zed 'uwsm app -- zeditor'"),
        { desc = "Focus/open Zed" })
    hl.bind("V", hl.dsp.exec_cmd(binDir .. "launch-or-focus delta 'uwsm app -- delta open'"),
        { desc = "Focus/open Delta" })
    hl.bind("O", hl.dsp.exec_cmd(binDir .. "launch-or-focus obsidian 'uwsm app -- obsidian'"),
        { desc = "Focus/open Obsidian" })
    hl.bind("B", hl.dsp.exec_cmd(binDir .. "launch-or-focus bitwarden 'uwsm app -- bitwarden-desktop'"),
        { desc = "Focus/open Bitwarden" })
    hl.bind("E", hl.dsp.exec_cmd(binDir .. "launch-or-focus-tui yazi"),
        { desc = "Focus/open Yazi" })
    hl.bind("C", hl.dsp.exec_cmd(binDir ..
            "launch-or-focus chromium 'uwsm app -- chromium --remote-debugging-port=9222 --no-first-run --no-default-browser-check'"),
        { desc = "Focus/open Chromium Debug" })
    hl.bind("P", hl.dsp.exec_cmd(binDir .. "launch-or-focus steam 'uwsm app -- steam -pipewire'"),
        { desc = "Focus/open Steam" })
    hl.bind("Escape", hl.dsp.submap("reset"), { desc = "Cancel app-jump" })
end)

-- Voxtype modifier suppression submap (prevents held modifiers from triggering binds during typed output)
-- Per Voxtype docs, avoid binding Escape here to prevent first-character drop; F12 is the emergency exit.
hl.define_submap("voxtype_suppress", function()
    hl.bind("F12", hl.dsp.submap("reset"), { desc = "Emergency exit voxtype_suppress" })
end)
