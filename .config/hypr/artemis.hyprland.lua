-- Machine settings for "artemis"
-- Symlink this file to ~/.config/hypr/local.hyprland.lua

hl.env("DOTFILES_THEME", "tokyo-night")
hl.env("PRIMARY_DISPLAY", "eDP-1")

----------------
--- MONITORS ---
----------------

-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x0", scale = 1 })

-- See https://wiki.hypr.land/configuring/core/rules/workspace-rules/
hl.workspace_rule({ workspace = "1", monitor = "eDP-1", default = true })
