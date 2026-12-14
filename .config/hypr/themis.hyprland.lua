-- Machine settings for "themis"
-- Symlink this file to ~/.config/hypr/local.hyprland.lua

hl.env("DOTFILES_THEME", "tokyo-night")
hl.env("PRIMARY_DISPLAY", "DP-5")

----------------
--- MONITORS ---
----------------

-- See https://wiki.hypr.land/configuring/core/monitors/
-- DP-4 is on the left, DP-5 is on the right. Both are horizontal.
hl.monitor({ output = "DP-4", mode = "2560x1440@240", position = "0x0",    scale = 1 })
hl.monitor({ output = "DP-5", mode = "2560x1440@240", position = "2560x0", scale = 1 })

-- Start the cursor on the primary display
hl.config({
    cursor = {
        default_monitor = "DP-5",
    },
})

-- See https://wiki.hypr.land/configuring/core/rules/workspace-rules/
hl.workspace_rule({ workspace = "1", monitor = "DP-5", default = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-5" })
hl.workspace_rule({ workspace = "3", monitor = "DP-5" })
hl.workspace_rule({ workspace = "7", monitor = "DP-4", default = true })
hl.workspace_rule({ workspace = "8", monitor = "DP-4" })
hl.workspace_rule({ workspace = "9", monitor = "DP-4" })
