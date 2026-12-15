-- Monitor configuration with native 100% scaling by default
-- Run `hyprctl monitors` to inspect exact connector names (e.g., eDP-1, DP-1, HDMI-A-1)

local primary_output = ""          -- Leave empty for auto/all, or set e.g. "eDP-1"
local primary_mode   = "preferred" -- Or explicit e.g. "1920x1080@120" or "2560x1440@165"
local primary_pos    = "auto"      -- Or explicit coordinates e.g. "0x0"
local primary_scale  = 1           -- 1 = native 100% scale (prevents oversized UI windows)

hl.monitor({
    output   = primary_output,
    mode     = primary_mode,
    position = primary_pos,
    scale    = primary_scale,
})

-- Fallback rule for any additional connected external display
hl.monitor({
    output   = "desc:*",
    mode     = "preferred",
    position = "auto-right",
    scale    = 1,
})

hl.config({
    xwayland = {
        -- Forces XWayland clients to render unscaled and let Hyprland scale cleanly
        force_zero_scaling = true,
    },
    cursor = {
        no_hardware_cursors = false,
        hide_on_key_press   = true,
        inactive_timeout    = 10,
        warp_on_change_workspace = 1,
    },
})
