-- App-to-workspace placement for Omarchy's per-monitor workspace blocks.
-- eDP-1 (primary/laptop) owns workspaces 1-10; HDMI-A-1 (left) owns 11-20.
local EDP = "eDP-1"
local HDMI = "HDMI-A-1"

local function place(match, workspace, monitor)
  o.window(match, {
    workspace = tostring(workspace),
    monitor = monitor,
  })
end

-- Left monitor (HDMI-A-1) slots 1-3.
place({ class = "^(vivaldi|vivaldi-stable)$" }, 11, HDMI)
place({ class = "^com\\.loungemusic\\.app$" }, 12, HDMI)
place({ class = "^(chrome-discord\\.com__.*|discord|Discord|vesktop|Vesktop)$" }, 13, HDMI)

-- Primary monitor (eDP-1) slots 2-7.
place({ class = "^(com\\.t3tools\\.T3Code|[Tt]3code)$" }, 2, EDP)
place({ class = "^(herdr-app|org\\.omarchy\\.herdr)$" }, 3, EDP)
place("^chromium$", 4, EDP)
place({ class = "^(com\\.stremio\\.[Ss]tremio|stremio|Stremio)$" }, 5, EDP)
place({ class = "^(steam|Steam)$", title = "^Steam$" }, 6, EDP)

-- Games on eDP slot 7: placement only, letting games manage their own fullscreen.
place({ class = "^(steam_app_.*|steam_proton|gamescope)$" }, 7, EDP)
place({ class = "^(com\\.mojang\\.minecraft|[Mm]inecraft.*)$" }, 7, EDP)
place({
  class = "^org\\.prismlauncher\\.PrismLauncher$",
  title = "^(.*([Mm]inecraft|FML|All [Tt]he [Mm]ods).*)$",
}, 7, EDP)
-- Catch other game windows already tagged by Omarchy's default game rules.
place({ tag = "game" }, 7, EDP)
