import Quickshell
import QtQuick

import "config.js" as Config

FloatingWindow {
    visible: true
    width: 200
    height: 100

    Text {
	anchors.centerIn: parent
	text: "Wassup I use arch btw"
	color: Config.colors.cyan
	font.family: Config.bar.fontFamily
	font.pixelSize: Config.bar.fontSize
    }
}
