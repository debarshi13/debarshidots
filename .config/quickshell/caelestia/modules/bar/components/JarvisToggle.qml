import "root:/widgets"
import "root:/services"
import "root:/config"
import Quickshell
import Quickshell.Io
import QtQuick

MaterialIcon {
    id: root

    property bool running: false

    text: "mic"
    color: running ? Colours.palette.m3primary : Colours.palette.m3outline
    fill: running ? 1 : 0
    font.bold: true
    font.pointSize: Appearance.font.size.normal

    Process {
        id: checkProc
        command: ["systemctl", "--user", "is-active", "jarvis-daemon"]
        running: true
        stdout: SplitParser {
            onRead: data => root.running = data.trim() === "active"
        }
    }

    Timer {
        interval: 3000
        running: true
        repeat: true
        onTriggered: checkProc.running = true
    }

    Process {
        id: startProc
        command: ["systemctl", "--user", "start", "jarvis-daemon", "jarvis-ui"]
        onExited: checkProc.running = true
    }

    Process {
        id: stopProc
        command: ["systemctl", "--user", "stop", "jarvis-daemon", "jarvis-ui"]
        onExited: checkProc.running = true
    }

    StateLayer {
        anchors.fill: undefined
        anchors.centerIn: parent

        implicitWidth: parent.implicitHeight + Appearance.padding.small * 2
        implicitHeight: implicitWidth

        radius: Appearance.rounding.full

        function onClicked(): void {
            if (root.running)
                stopProc.running = true;
            else
                startProc.running = true;
        }
    }
}
