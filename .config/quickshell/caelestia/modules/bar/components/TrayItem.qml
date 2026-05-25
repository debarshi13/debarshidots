pragma ComponentBehavior: Bound

import "root:/widgets"
import "root:/config"
import "root:/modules/bar/popouts" as BarPopouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.SystemTray
import QtQuick

Item {
    id: root

    required property SystemTrayItem modelData
    required property int index
    property BarPopouts.Wrapper popouts
    property real trayY

    implicitWidth: Appearance.font.size.small * 2
    implicitHeight: Appearance.font.size.small * 2

    IconImage {
        id: icon

        source: {
            let icon = root.modelData.icon;
            if (icon.includes("?path=")) {
                const [name, path] = icon.split("?path=");
                icon = `file://${path}/${name.slice(name.lastIndexOf("/") + 1)}`;
            }
            return icon;
        }
        asynchronous: true
        anchors.fill: parent
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        cursorShape: Qt.PointingHandCursor
        hoverEnabled: true

        onClicked: event => {
            if (event.button === Qt.LeftButton) {
                root.modelData.activate();
            }
            if (event.button === Qt.RightButton || event.button === Qt.LeftButton) {
                if (root.popouts) {
                    root.popouts.currentName = `traymenu${root.index}`;
                    root.popouts.currentCenter = Qt.binding(() => root.trayY + root.y + root.implicitHeight / 2);
                    root.popouts.hasCurrent = true;
                }
            }
        }
    }
}
