-- Machine settings for "ares"
-- Symlink this file to ~/.config/hypr/local.hyprland.lua

hl.env("DOTFILES_THEME", "tokyo-night")
hl.env("PRIMARY_DISPLAY", "eDP-1")

----------------
--- MONITORS ---
----------------

-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "0x0",      scale = 1 })
hl.monitor({ output = "DP-2",    mode = "preferred", position = "1920x-745", scale = 1, transform = 1 })
hl.monitor({ output = "eDP-1",   mode = "preferred", position = "800x1180", scale = 1 })

-- See https://wiki.hypr.land/configuring/core/rules/workspace-rules/
hl.workspace_rule({ workspace = "1", monitor = "eDP-1",   default = true })
hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-1", default = true })
hl.workspace_rule({ workspace = "3", monitor = "DP-2",    default = true })
hl.workspace_rule({ workspace = "7", monitor = "eDP-1" })
hl.workspace_rule({ workspace = "8", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "9", monitor = "DP-2" })

hl.workspace_rule({ workspace = "3", layout_opts = { orientation = "top" } })
hl.workspace_rule({ workspace = "9", layout_opts = { orientation = "top" } })

-- See https://wiki.hypr.land/configuring/core/devices/
hl.device({
    name        = "synps/2-synaptics-touchpad",
    sensitivity = 0.5,
})
