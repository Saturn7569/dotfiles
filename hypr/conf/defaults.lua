return {
    terminal = "ghostty",
    commands = {
	launcher = "rofi -show drun -show-icons",
    },
    bar_path = "~/.config/quickshell/bar.qml",
    autostart = function()
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("noctalia")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")

	hl.env("HYPRCURSOR_THEME", "oblique-cursor-dark")
	hl.env("HYPRCURSOR_SIZE", 24)
    end,
}
