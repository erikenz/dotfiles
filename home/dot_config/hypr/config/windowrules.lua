-- Window rules wiki https://wiki.hypr.land/Configuring/Basics/Window-Rules/

-- Generic floating position
-- No `center` on purpose: Hyprland already centers floats that don't request a position, and
-- forcing center overrides app-requested positions (which breaks popup menus, e.g. VLC's).
hl.window_rule({ match = { float = true }, persistent_size = true })

-- Steam's update loader floats at the top-left on startup; center it instead.
-- Must match non-empty titles (title = "^(.+)$"): Steam's dropdown menus and
-- context popups are class `steam` with empty titles, and forcing center breaks their positioning.
hl.window_rule({ match = { class = "^(steam|Steam)$", title = "^(.+)$", float = true }, center = true })

-- Picture-in-Picture
hl.window_rule({
	match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" },
	float = true,
	keep_aspect_ratio = true,
	size = { "max(monitor_w, monitor_h)*0.25", "min(monitor_w, monitor_h)*0.25" },
	pin = true,
})

-- Gaming
local gamingApps = "^(steam_app.*|gamescope|RocketLeague.*|rocketleague.*|[Mm]inecraft.*)$"
local gamingWorkspace = "name:gaming"

hl.window_rule({
	match = { content = "game" },
	workspace = gamingWorkspace,
	monitor = MONITOR1,
	idle_inhibit = "fullscreen",
})
hl.window_rule({
	match = { xdg_tag = "^(.*game.*)$" },
	workspace = gamingWorkspace,
	monitor = MONITOR1,
	fullscreen_state = 2,
	content = "game",
	sync_fullscreen = true,
	idle_inhibit = "fullscreen",
})
hl.window_rule({ match = { class = "^(steam)$", title = "^(Friends List|Freundesliste)$" }, float = true })
hl.window_rule({
	match = { class = "^(steam)$", title = "^(Launching\\.{3})$" },
	float = true,
	center = true,
	workspace = gamingWorkspace,
	monitor = MONITOR1,
})
hl.window_rule({
	match = {
		class = gamingApps,
		title = "negative:^(Battle\\.net.*|Blizzard.*|Wine System Tray)$",
	},
	content = "game",
	decorate = false,
	fullscreen_state = 2,
	opaque = true,
	size = { "monitor_w", "monitor_h" },
	-- Note: immediate = true (tearing) omitted to prevent atomic DRM commit rejection on hybrid graphics
	sync_fullscreen = true,
	confine_pointer = true,
	idle_inhibit = "fullscreen",
	workspace = gamingWorkspace,
	monitor = MONITOR1,
})
hl.window_rule({
	match = {
		class = "^($|[Mm]inecraft.*|org\\.prismlauncher\\.PrismLauncher)$",
		initial_title = "^([Mm]inecraft.*|FML.*|All [Tt]he [Mm]ods.*)$",
	},
	content = "game",
	confine_pointer = true,
	opaque = true,
	idle_inhibit = "fullscreen",
	workspace = gamingWorkspace,
	monitor = MONITOR1,
	fullscreen_state = 2,
	sync_fullscreen = true,
	suppress_event = "fullscreen activate activatefocus",
})
hl.window_rule({
	match = {
		class = "^($|[Mm]inecraft.*|org\\.prismlauncher\\.PrismLauncher)$",
		title = "^([Mm]inecraft.*|All [Tt]he [Mm]ods.*)$",
	},
	content = "game",
	confine_pointer = true,
	opaque = true,
	idle_inhibit = "fullscreen",
	workspace = gamingWorkspace,
	monitor = MONITOR1,
	fullscreen_state = 2,
	sync_fullscreen = true,
	suppress_event = "fullscreen activate activatefocus",
})

-- Auto-enable Noctalia Do Not Disturb while a game is in true fullscreen on any active monitor
-- so notification popups never break direct_scanout. Preserves manually enabled DND.
do
	local dndBin = (os.getenv("HOME") or "") .. "/.config/hypr/bin/fullscreen-dnd"
	local autoDndActive = false

	local function hasVisibleFullscreenGame()
		for _, mon in ipairs(hl.get_monitors()) do
			local ws = mon.active_workspace
			if ws and ws.has_fullscreen and (ws.fullscreen_mode or 0) >= 2 then
				local w = ws.fullscreen_window
				if ws.name == "gaming" or (w and w.content_type == "game") then
					return true
				end
			end
		end
		return false
	end

	local function syncGamingDnd()
		local shouldEnable = hasVisibleFullscreenGame()
		if shouldEnable == autoDndActive then
			return
		end
		autoDndActive = shouldEnable
		hl.exec_cmd(dndBin .. (shouldEnable and " on" or " off"))
	end

	hl.on("window.fullscreen", syncGamingDnd)
	hl.on("window.close", syncGamingDnd)
	hl.on("window.move_to_workspace", syncGamingDnd)
	hl.on("workspace.active", syncGamingDnd)
	hl.on("hyprland.shutdown", function()
		if autoDndActive then
			autoDndActive = false
			hl.exec_cmd(dndBin .. " off")
		end
	end)
end

-- Apps
hl.window_rule({
	match = { class = "^(.*\\.exe)$", float = true },
	monitor = PRIMARY_MONITOR,
	center = true,
	fullscreen_state = 0,
})
hl.window_rule({ match = { class = "^(vesktop|discord)$" }, monitor = MONITOR2 })
hl.window_rule({
	match = { class = "^(.*[Cc]alculator.*)$" },
	float = true,
	size = { "max(monitor_w, monitor_h)*0.17", "min(monitor_w, monitor_h)*0.43" },
})
hl.window_rule({ match = { class = "^(org\\.kde\\.keditfiletype)$" }, float = true })
hl.window_rule({
	match = { class = "^(org\\.kde\\.ark)$" },
	size = { "max(monitor_w, monitor_h)*0.40", "min(monitor_w, monitor_h)*0.40" },
})
hl.window_rule({
	match = { class = "^(.*swash)$", title = "^(Swash)$" },
	min_size = { "max(monitor_w, monitor_h)*0.35", "min(monitor_w, monitor_h)*0.35" },
	float = true,
})
hl.window_rule({
	match = { class = "^(dev\\.)?(noctalia\\.Noctalia(\\.Settings)?)$" },
	float = true,
	size = { "monitor_w*0.70", "monitor_h*0.70" },
})
hl.window_rule({
	match = {
		class = "^(org\\.kde\\.dolphin)$",
		title = "negative:^(Moving.*|Create New.*|Extract.*|Compress.*|Copying.*|Progress.*|Configure.*|Properties.*|Choose\\sApplication.*)$",
	},
	tile = true,
})

-- Opacity Overrides
local terminals = "^(kitty|ghostty|herdr-app|[Kk]onsole|Alacritty|gnome-terminal|xfce[0-9]?-terminal|org\\.cachyos\\..*)$"

hl.window_rule({ match = { class = "^(firefox|zen)$" }, opacity = "1.0 override" })
hl.window_rule({ match = { class = terminals }, opacity = "1.0 override" })
hl.window_rule({
	match = { class = "^(imv|mpv|org.kde.haruna|.*plex.*|org\\.kde\\.gwenview|.*vlc.*)$" },
	opacity = "1.0 override",
})

-- Float Utility Windows
local floatApps = {
	{ class = "^(kvantummanager|qt[56]ct|nwg-look)$" },
	{ class = "^(org.pulseaudio.pavucontrol|blueman-manager|nm-applet|nm-connection-editor)$" },
	{ title = "^(Winetricks.*|Protontricks.*)$" },
}
for _, m in ipairs(floatApps) do
	hl.window_rule({ match = m, float = true })
end

-- Float Common Modals
local modalMatches = {
	{
		title = "^(Open|Authentication Required|Add Folder to Workspace|Choose Files|Save As|Confirm to replace files|File Operation Progress)$",
	},
	{ initial_title = "^(Open File)$" },
	{ class = "^([Xx]dg-desktop-portal-gtk)$" },
	{ title = "^(File Upload|Choose wallpaper|Library)(.*)$" },
	{ class = "^(.*dialog.*)$" },
	{ title = "^(.*dialog.*)$" },
	{ class = "^(hyprland-share-picker)$" },
}
for _, m in ipairs(modalMatches) do
	hl.window_rule({ match = m, float = true })
end

-- Ignore maximize requests from all apps
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

-----------------------------------
---- USER CUSTOM WINDOW RULES ----
-----------------------------------

-- Steam workspace & window management
hl.window_rule({
	match = { class = "^(steam|Steam)$", title = "^(Steam)$" },
	workspace = 10,
	monitor = MONITOR1,
	tile = true,
})
hl.window_rule({
	match = { class = "^(steam|Steam)$", title = "^Steam Big Picture Mode$" },
	workspace = 10,
	monitor = MONITOR1,
	float = true,
})
-- Bear and Breakfast resizes its window to ~342px during loading screens,
-- which flips the Steam Link stream resolution and stalls the client decoder.
-- Keep the window fullscreen so the stream resolution stays fixed.
hl.window_rule({
	match = { class = "^steam_app_0$", title = "^BearAndBreakfast$" },
	monitor = MONITOR1,
	float = true,
	size = { 1920, 1080 },
	center = true,
	idle_inhibit = "fullscreen",
})
-- B&B under Heroic's gamescope: the outer window is class 'gamescope' (title
-- 'BearAndBreakfast'). Pin it to the streamed monitor (eDP-1) so the TV always
-- sees it, whatever workspace/monitor Hyprland would pick by default.
hl.window_rule({
	match = { class = "^gamescope$", title = "^BearAndBreakfast$" },
	monitor = MONITOR1,
	idle_inhibit = "fullscreen",
})
hl.window_rule({
	match = { class = "^(steam|Steam)$", title = "negative:^(Steam)$" },
	float = true,
})
hl.window_rule({
	match = { class = "^(steam|Steam)$", title = "^$" },
	stay_focused = true,
	min_size = { 1, 1 },
})

-- Vesktop workspace
hl.window_rule({
	match = { class = "^(vesktop)$" },
	workspace = 9,
	monitor = MONITOR2,
})

-- Lounge (YouTube Music wrapper) workspace
-- No `monitor` rule: workspace 8 is already mapped to MONITOR2 in workspaces.lua,
-- and a non-silent `monitor` rule warps cursor/focus to MONITOR2.
hl.window_rule({
	match = { class = "^(com\\.loungemusic\\.app)$" },
	workspace = "8 silent",
	no_initial_focus = true,
	focus_on_activate = false,
})

-- Lounge plugin panels: small tool windows, always floating (the main window
-- and the state monitor stay tiled). Not pinned: they live on the music
-- workspace only.
hl.window_rule({
	match = {
		class = "^(com\\.loungemusic\\.app)$",
		title = "^(Synced lyrics|Volume step|Playback speed|Picture in picture|Ad blocker|Shortcuts|Channel defaults|Skip list|Precise volume)$",
	},
	float = true,
})

-- Streaming sites full opacity
hl.window_rule({
	match = { title = ".*(YouTube|Kick|Twitch|Disney\\+).*" },
	opacity = "1.0 override",
})

-- Pot translator float
hl.window_rule({
	match = { class = "^(pot)$" },
	float = true,
})

-- Zed workspace
hl.window_rule({
	match = { class = "^(dev\\.zed\\.Zed)$" },
	workspace = 3,
	monitor = MONITOR1,
})

-- Delta workspace
hl.window_rule({
	match = { class = "^(dev\\.zed\\.Delta)$" },
	workspace = 3,
	monitor = MONITOR1,
})

-- T3 Code workspace
hl.window_rule({
	match = { class = "^(com\\.t3tools\\.T3Code|[Tt]3code)$" },
	workspace = 3,
	monitor = MONITOR1,
})

-- Ferdium workspace
hl.window_rule({
	match = { class = "^([Ff]erdium)$" },
	workspace = 6,
	monitor = MONITOR1,
})

-- Herdr Desktop workspace
hl.window_rule({
	match = { class = "^(herdr-app)$" },
	workspace = 5,
	monitor = MONITOR1,
})

-- WatchDeck workspace (workspace 7 is already mapped to MONITOR1 in workspaces.lua)
hl.window_rule({
	match = { class = "^(watchdeck)$" },
	workspace = "7 silent",
})

-- Stremio workspace
hl.window_rule({
	match = { class = "^(com\\.stremio\\.stremio|stremio)$" },
	workspace = 7,
	monitor = MONITOR1,
})

-- Chromium Debug workspace
hl.window_rule({
	match = { class = "^(chromium)$" },
	workspace = 4,
	monitor = MONITOR1,
})

-- Vivaldi workspace
hl.window_rule({
	match = { class = "^([Vv]ivaldi.*)$" },
	workspace = 1,
	monitor = MONITOR2,
})

-- Prism Launcher
hl.window_rule({
	match = { class = "^(org\\.prismlauncher\\.PrismLauncher)$", title = "^(Prism Launcher.*)$" },
	workspace = 10,
	monitor = MONITOR1,
})
hl.window_rule({
	match = {
		class = "^(org\\.prismlauncher\\.PrismLauncher)$",
		title = "^(Console window.*|Edit Instance.*|Select .*|Settings.*|Mod Downloader.*)$",
	},
	float = true,
})

-- Faugus Launcher & Battle.net
hl.window_rule({
	match = { class = "^(io\\.github\\.Faugus\\.faugus-launcher)$", title = "^(Faugus.*)$" },
	workspace = 10,
	monitor = MONITOR1,
})
hl.window_rule({
	match = { class = "^(io\\.github\\.Faugus\\.faugus-launcher)$", title = "negative:^(Faugus.*)$" },
	float = true,
	center = true,
})
hl.window_rule({
	match = { class = "^(steam_app_faugus5dd8f7d6|battle\\.net\\.exe)$", title = "^(Battle\\.net)$" },
	workspace = 10,
	monitor = MONITOR1,
	opaque = true,
	fullscreen_state = 0,
	confine_pointer = false,
	decorate = true,
})
hl.window_rule({
	match = { class = "^(steam_app_faugus5dd8f7d6|battle\\.net\\.exe)$", title = "^(Battle\\.net .+|Blizzard.*)$" },
	workspace = 10,
	monitor = MONITOR1,
	float = true,
	center = true,
	opaque = true,
	fullscreen_state = 0,
	confine_pointer = false,
	decorate = true,
})
hl.window_rule({
	match = { class = "^(steam_app_faugus5dd8f7d6|battle\\.net\\.exe)$", title = "^(Wine System Tray)$" },
	float = true,
	no_initial_focus = true,
})
-- Proton's hidden explorer.exe /desktop helper shares Battle.net's class with an empty title;
-- keep it invisible on workspace 10 so it never opens fullscreen on the gaming workspace,
-- triggers auto-DND, or creates an extra special-workspace pill in the bar.
hl.window_rule({
	match = { class = "^(steam_app_faugus5dd8f7d6)$", title = "^$" },
	workspace = "10 silent",
	content = "none",
	fullscreen_state = 0,
	sync_fullscreen = false,
	confine_pointer = false,
	idle_inhibit = "none",
	float = true,
	decorate = false,
	no_shadow = true,
	no_blur = true,
	opacity = "0.0 override",
	size = { 1, 1 },
	move = { 0, 0 },
	no_initial_focus = true,
	no_focus = true,
})

-- Android Emulator & Studio
-- The emulator opens two windows of class `Emulator`: the phone and its detached control
-- toolbar. Both report the *initial* title "Emulator", and static rules only ever see the
-- initial title, so a title rule cannot tell them apart. Float both here, then tile the
-- phone back once it renames itself (see the title event below) - the toolbar keeps the
-- plain "Emulator" title and stays floating as a side panel.
hl.window_rule({
	match = { class = "^([Ee]mulator|qemu-system-.*)$", title = "^(Emulator)$" },
	workspace = 4,
	monitor = MONITOR1,
	float = true,
	opaque = true,
})
-- no_initial_focus / focus_on_activate: starting the emulator must not drag you off the
-- workspace you're on (the emulator asks for activation when it finishes booting).
hl.window_rule({
	match = { class = "^([Ee]mulator|qemu-system-.*)$" },
	workspace = 4,
	monitor = MONITOR1,
	opaque = true,
	no_initial_focus = true,
	focus_on_activate = false,
})

hl.on("window.title", function(w)
	if w and w.class == "Emulator" and w.title:match("^Android Emulator") then
		hl.dispatch(hl.dsp.window.float({ window = w, action = "disable" }))
	end
end)
hl.window_rule({
	match = {
		class = "^(jetbrains-studio)$",
		title = "^(Welcome to Android Studio|Settings|Preferences|Device Manager|SDK Manager|win[0-9]+)$",
	},
	float = true,
})

-- Noctalia layer rule
hl.layer_rule({
	name = "noctalia",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
	ignore_alpha = 0.5,
	blur = true,
	blur_popups = true,
})
