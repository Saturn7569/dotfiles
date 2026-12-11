const colors = {
    bg: "#1a1b26",
    bgDark: "#16161e",
    fg: "#a9b1d6",
    muted: "#444b6a",
    cyan: "#0db9d7",
    red: "#f7768e",
    purple: "#ad8ee6"
}

const bar = {
    fontFamily: "JetBrainsMono Nerd Font",
    fontSize: 16,
    height: 30,
    commands: {
	onAudioClicked: 'hl.dsp.exec_cmd("ghostty -e pulsetui",{float=true,center=true,size={800,600}})'
    }
}

const notifications = {
    timeout: 5000, // 5s
}
