import "root:/widgets"
import "root:/services"
import "root:/config"
import QtQuick

Column {
    id: root

    spacing: Appearance.spacing.normal

    StyledText {
        text: Network.active
            ? qsTr("Connected to: %1").arg(Network.active.ssid)
            : Network.ethernet
                ? qsTr("Connected via Ethernet")
                : qsTr("Not connected")
    }

    StyledText {
        visible: Network.active !== null
        text: qsTr("Strength: %1/100").arg(Network.active?.strength ?? 0)
    }

    StyledText {
        visible: Network.active !== null
        text: qsTr("Frequency: %1 MHz").arg(Network.active?.frequency ?? 0)
    }
}
