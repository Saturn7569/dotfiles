-- Monitor setup
hl.monitor {
    output = "",
    mode = "2560x1440@120",
    position = "auto",
    scale = 1
}

-- Imports
require("conf.binds")
local defaults = require("conf.defaults")

hl.config(require("conf.config"))

hl.on("hyprland.start", defaults.autostart)
