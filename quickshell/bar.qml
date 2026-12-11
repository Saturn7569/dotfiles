import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Io
import QtQuick
import QtQuick.Layouts

import "config.js" as Config

PanelWindow {
    anchors.top: true
    anchors.left: true
    anchors.right: true
    implicitHeight: Config.bar.height
    color: Config.colors.bg

    property string activeWindow: "Window"

    Process {
	id: windowProc
	command: ["sh", "-c", "hyprctl activewindow -j | jq -r '.initialTitle // empty'"]
	stdout: StdioCollector {
	    onStreamFinished: {
		if (this.text && this.text.trim()) {
		    activeWindow = this.text.trim()
		}
	    }
	}
	running: true
	onRunningChanged: if (!running) running = true
    }

    SystemClock {
	id: clock
	precision: SystemClock.Seconds
    }

    RowLayout {
	anchors.fill: parent
	anchors.margins: 8
	spacing: 5

	Repeater {
	    model: 9

	    Text {
		property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
		property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)

		text: index + 1
		color: isActive ? Config.colors.cyan : (ws ? Config.colors.fg : Config.colors.muted)
		font {
		    pixelSize: Config.bar.fontSize
		    bold: isActive
		    family: Config.bar.fontFamily
		}

		MouseArea {
		    anchors.fill: parent
		    onClicked: Hyprland.dispatch("hl.dsp.focus{workspace=" + (index + 1) + "}")
		}
	    }
	}

	Rectangle {
	    Layout.preferredWidth: 1
	    Layout.preferredHeight: 16
	    Layout.alignment: Qt.AlignVCenter
	    Layout.leftMargin: 8
	    Layout.rightMargin: 8
	    color: Config.colors.muted
	}

	Text {
	    text: activeWindow
	    color: Config.colors.purple
	    font: {
		pixelSize: Config.bar.fontSize
		family: Config.bar.fontFamily
	    }
	}

	Rectangle {
	    Layout.preferredWidth: 1
	    Layout.preferredHeight: 16
	    Layout.alignment: Qt.AlignVCenter
	    Layout.leftMargin: 8
	    Layout.rightMargin: 8
	    color: Config.colors.muted
	}

	Item { Layout.fillWidth: true }

	Text {
	    text: Qt.formatDateTime(clock.date, "hh:mm - yyyy - dd.MM")
	    color: Config.colors.fg
	    font: {
		pixelSize: Config.bar.fontSize
		family: Config.bar.fontFamily
	    }
	}

	Item { Layout.fillWidth: true }

	Text {
	    text: ""
	    color: Config.colors.fg
	    font: {
		pixelSize: Config.bar.fontSize
		family: Config.bar.fontFamily
	    }

	    MouseArea {
		anchors.fill: parent
		onClicked: Hyprland.dispatch(Config.bar.commands.onAudioClicked)
	    }
	}

    }
}
