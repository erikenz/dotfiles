-- App-to-workspace placement for Omarchy's per-monitor workspace blocks.
-- Workspaces 1-10 belong to MONITOR1 (eDP-1, internal/primary, monitor ID 0);
-- workspaces 11-20 belong to MONITOR2 (HDMI-A-1, left, monitor ID 1).
local MONITOR1 = "0" -- eDP-1
-- local MONITOR2 = "1" -- HDMI-A-1 (home Samsung)
local MONITOR2 = "HDMI-A-1" -- vacation old Samsung TV

local function place(match, workspace, monitor)
  o.window(match, {
    workspace = tostring(workspace),
    monitor = monitor,
  })
end

-- Left monitor (MONITOR2 / HDMI-A-1) slots 1-3.
-- Home Samsung block (11-20):
-- place({ class = "^(vivaldi|vivaldi-stable)$" }, 11, MONITOR2)
-- place({ class = "^com\\.loungemusic\\.app$" }, 12, MONITOR2)
-- place({ class = "^(chrome-discord\\.com__.*|discord|Discord|vesktop|Vesktop)$" }, 13, MONITOR2)
-- Vacation old TV block (21-30):
place({ class = "^(vivaldi|vivaldi-stable)$" }, 21, MONITOR2)
place({ class = "^com\\.loungemusic\\.app$" }, 22, MONITOR2)
place({ class = "^(chrome-discord\\.com__.*|discord|Discord|vesktop|Vesktop)$" }, 23, MONITOR2)

-- Primary monitor (MONITOR1 / eDP-1) slots 2-7.
place({ class = "^(com\\.t3tools\\.T3Code|[Tt]3code)$" }, 2, MONITOR1)
place({ class = "^(herdr-app|org\\.omarchy\\.herdr)$" }, 3, MONITOR1)
place("^chromium$", 4, MONITOR1)
place({ class = "^chrome-debug$" }, 4, MONITOR1)
place({ class = "^(com\\.stremio\\.[Ss]tremio|stremio|Stremio)$" }, 5, MONITOR1)
place({ class = "^(steam|Steam)$", title = "^Steam$" }, 6, MONITOR1)

-- Games on MONITOR1 slot 7: placement only, letting games manage their own fullscreen.
place({ class = "^(steam_app_.*|steam_proton|gamescope)$" }, 7, MONITOR1)
place({ class = "^(com\\.mojang\\.minecraft|[Mm]inecraft.*)$" }, 7, MONITOR1)
place({
  class = "^org\\.prismlauncher\\.PrismLauncher$",
  title = "^(.*([Mm]inecraft|FML|All [Tt]he [Mm]ods).*)$",
}, 7, MONITOR1)
-- Catch other game windows already tagged by Omarchy's default game rules.
place({ tag = "game" }, 7, MONITOR1)

-- Vivaldi opens the Bitwarden extension popup as a regular vivaldi-stable
-- window, so Omarchy's extension-id rule doesn't catch it. Float it instead,
-- undoing the Vivaldi placement rule above so it stays on the monitor and
-- workspace it was triggered from.
o.window({ class = "^vivaldi-stable$", title = "^Bitwarden - Vivaldi$" }, {
  float = true,
  center = true,
  monitor = "unset",
  workspace = "unset",
})
