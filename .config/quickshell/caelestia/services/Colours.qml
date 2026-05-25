pragma Singleton

import "root:/config"
import "root:/utils"
import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    readonly property list<string> colourNames: ["rosewater", "flamingo", "pink", "mauve", "red", "maroon", "peach", "yellow", "green", "teal", "sky", "sapphire", "blue", "lavender"]

    property bool showPreview
    property bool endPreviewOnNextChange
    property bool light
    readonly property Colours palette: showPreview ? preview : current
    readonly property Colours current: Colours {}
    readonly property Colours preview: Colours {}
    readonly property Transparency transparency: Transparency {}

    function alpha(c: color, layer: bool): color {
        if (!transparency.enabled)
            return c;
        c = Qt.rgba(c.r, c.g, c.b, layer ? transparency.layers : transparency.base);
        if (layer)
            c.hsvValue = Math.max(0, Math.min(1, c.hslLightness + (light ? -0.2 : 0.2))); // TODO: edit based on colours (hue or smth)
        return c;
    }

    function on(c: color): color {
        if (c.hslLightness < 0.5)
            return Qt.hsla(c.hslHue, c.hslSaturation, 0.9, 1);
        return Qt.hsla(c.hslHue, c.hslSaturation, 0.1, 1);
    }

    function load(data: string, isPreview: bool): void {
        const colours = isPreview ? preview : current;
        for (const line of data.trim().split("\n")) {
            let [name, colour] = line.split(" ");
            name = name.trim();
            name = colourNames.includes(name) ? name : `m3${name}`;
            if (colours.hasOwnProperty(name))
                colours[name] = `#${colour.trim()}`;
        }

        if (!isPreview || (isPreview && endPreviewOnNextChange)) {
            showPreview = false;
            endPreviewOnNextChange = false;
        }
    }

    function setMode(mode: string): void {
        setModeProc.command = ["caelestia", "scheme", "dynamic", "default", mode];
        setModeProc.startDetached();
    }

    Process {
        id: setModeProc
    }

    FileView {
        path: `${Paths.state}/scheme/current-mode.txt`
        watchChanges: true
        onFileChanged: reload()
        onLoaded: root.light = text() === "light"
    }

    FileView {
        path: `${Paths.state}/scheme/current.txt`
        watchChanges: true
        onFileChanged: reload()
        onLoaded: root.load(text(), false)
    }

    component Transparency: QtObject {
        readonly property bool enabled: false
        readonly property real base: 0.78
        readonly property real layers: 0.58
    }

    component Colours: QtObject {
        property color m3primary_paletteKeyColor: "#992233"
        property color m3secondary_paletteKeyColor: "#7a5a90"
        property color m3tertiary_paletteKeyColor: "#4a7a8a"
        property color m3neutral_paletteKeyColor: "#504850"
        property color m3neutral_variant_paletteKeyColor: "#584858"
        property color m3background: "#0e0a12"
        property color m3onBackground: "#e0dde8"
        property color m3surface: "#0e0a12"
        property color m3surfaceDim: "#0a0810"
        property color m3surfaceBright: "#2a2430"
        property color m3surfaceContainerLowest: "#06040a"
        property color m3surfaceContainerLow: "#120e18"
        property color m3surfaceContainer: "#1a1520"
        property color m3surfaceContainerHigh: "#221c28"
        property color m3surfaceContainerHighest: "#2a2432"
        property color m3onSurface: "#e0dde8"
        property color m3surfaceVariant: "#383040"
        property color m3onSurfaceVariant: "#b8b0c0"
        property color m3inverseSurface: "#e0dde8"
        property color m3inverseOnSurface: "#1a1520"
        property color m3outline: "#706878"
        property color m3outlineVariant: "#383040"
        property color m3shadow: "#000000"
        property color m3scrim: "#000000"
        property color m3surfaceTint: "#cc2233"
        property color m3primary: "#cc2233"
        property color m3onPrimary: "#ffffff"
        property color m3primaryContainer: "#4a0d15"
        property color m3onPrimaryContainer: "#f0c0c4"
        property color m3inversePrimary: "#ff6a70"
        property color m3secondary: "#b07ed8"
        property color m3onSecondary: "#1e1030"
        property color m3secondaryContainer: "#3d2854"
        property color m3onSecondaryContainer: "#e0d0f0"
        property color m3tertiary: "#6aaa9a"
        property color m3onTertiary: "#0a2820"
        property color m3tertiaryContainer: "#1a3a32"
        property color m3onTertiaryContainer: "#c0e8e0"
        property color m3error: "#ff4455"
        property color m3onError: "#440008"
        property color m3errorContainer: "#6a0010"
        property color m3onErrorContainer: "#ffc0c4"
        property color m3primaryFixed: "#f0c0c4"
        property color m3primaryFixedDim: "#cc2233"
        property color m3onPrimaryFixed: "#2a0008"
        property color m3onPrimaryFixedVariant: "#8c1520"
        property color m3secondaryFixed: "#e0d0f0"
        property color m3secondaryFixedDim: "#b07ed8"
        property color m3onSecondaryFixed: "#120820"
        property color m3onSecondaryFixedVariant: "#3d2854"
        property color m3tertiaryFixed: "#c0e8e0"
        property color m3tertiaryFixedDim: "#6aaa9a"
        property color m3onTertiaryFixed: "#061a14"
        property color m3onTertiaryFixedVariant: "#1a3a32"

        property color rosewater: "#e8b4b8"
        property color flamingo: "#d04143"
        property color pink: "#c4737a"
        property color mauve: "#9259bd"
        property color red: "#cc2233"
        property color maroon: "#8c1520"
        property color peach: "#c4735a"
        property color yellow: "#d4a843"
        property color green: "#5a8a5a"
        property color teal: "#4a8a8a"
        property color sky: "#6a8aaa"
        property color sapphire: "#5a7a9a"
        property color blue: "#5a6a9a"
        property color lavender: "#b07ed8"
    }
}
