require("config.animations")
require("config.autostart")
require("config.colors")
require("config.decorations")
require("config.variables")
require("config.environment")
require("config.inputs")
require("config.binds")
require("config.misc")
require("config.monitors")
require("config.windowrules")
require("config.workspaces")

-- For Noctalia Color templates
local noctalia = require("noctalia")
noctalia.apply_theme()

-- Enhance active window focus visibility using Noctalia's live palette
-- (applied after noctalia.apply_theme so template regeneration never clobbers it)
local function with_alpha(rgb_str, hex_alpha)
    local hex = rgb_str and rgb_str:match("^rgb%((%x%x%x%x%x%x)%)$")
    return hex and ("rgba(" .. hex .. hex_alpha .. ")") or rgb_str
end

hl.config({
    general = {
        col = {
            active_border = {
                colors = { noctalia.colors.primary, noctalia.colors.secondary },
                angle = 45,
            },
            inactive_border = with_alpha(noctalia.colors.surface, "cc"),
        },
    },
    decoration = {
        shadow = {
            enabled = true,
            range = 14,
            render_power = 3,
            color = with_alpha(noctalia.colors.primary, "55"),
            color_inactive = "rgba(00000044)",
        },
    },
})
