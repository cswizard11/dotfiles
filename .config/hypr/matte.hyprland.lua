-- Machine settings for "matte"
-- Symlink this file to ~/.config/hypr/local.hyprland.lua

hl.env("DOTFILES_THEME", "tokyo-night")
hl.env("PRIMARY_DISPLAY", "DP-2")

----------------
--- MONITORS ---
----------------

-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({ output = "DP-2",     mode = "2560x1440@180", position = "0x0",       scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@75",  position = "-1080x-350", scale = 1, transform = 3 })

-- See https://wiki.hypr.land/configuring/core/rules/workspace-rules/
hl.workspace_rule({ workspace = "1", monitor = "DP-2",     default = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-2" })
hl.workspace_rule({ workspace = "3", monitor = "DP-2" })
hl.workspace_rule({ workspace = "7", monitor = "HDMI-A-1", layout_opts = { orientation = "top" }, default = true })
hl.workspace_rule({ workspace = "8", monitor = "HDMI-A-1", layout_opts = { orientation = "top" } })
hl.workspace_rule({ workspace = "9", monitor = "HDMI-A-1", layout_opts = { orientation = "top" } })
