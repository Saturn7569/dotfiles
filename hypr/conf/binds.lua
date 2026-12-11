local mainMod = "SUPER"
local defaults = require("conf.defaults")

local hypr_shutdown = "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(defaults.terminal))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(hypr_shutdown))

-- hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(defaults.commands.launcher))

hl.bind(mainMod .. " + h", hl.dsp.focus{direction = "left"})
hl.bind(mainMod .. " + j", hl.dsp.focus{direction = "down"})
hl.bind(mainMod .. " + k", hl.dsp.focus{direction = "up"})
hl.bind(mainMod .. " + l", hl.dsp.focus{direction = "right"})

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus{workspace = i})
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move{workspace = i})
end

hl.bind(mainMod .. " + w", hl.dsp.window.close())

hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.window.float())

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- NOCTALIA KEYBINDS
hl.bind("ALT + TAB", hl.dsp.exec_cmd("noctalia msg window-switcher hold reverse"))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("noctalia msg volume-up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("noctalia msg volume-down"))
