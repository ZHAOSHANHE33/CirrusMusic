pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Window
import QtQuick.Effects
import Cirrus.Theme

// 凝光 (COUI) backdrop (设置 › 外观 › 凝光视效): a clean, low-chroma base with three
// large soft lights in the seed's hue plus a faint light under the pointer. The layer is
// blurred once with MultiEffect (Qt Quick has no BackdropFilter), so the glass panel,
// rail and mini player above it show a true Gaussian-blurred light through them.
// Everything is static under reduced motion or the software renderer.
Item {
    id: root

    visible: Theme.coui

    readonly property bool animated: Theme.coui && !Theme.motion.reduced
                                     && GraphicsInfo.api !== GraphicsInfo.Software
                                     && GraphicsInfo.api !== GraphicsInfo.Unknown
    readonly property real hue: Theme.color.primary.hslHue
    readonly property real span: Math.max(root.width, root.height)

    Rectangle {
        anchors.fill: parent
        color: Theme.color.surfaceContainer
    }

    Item {
        anchors.fill: parent
        layer.enabled: root.visible
        layer.effect: MultiEffect {
            blurEnabled: true
            blurMax: 48
            blur: 1
            autoPaddingEnabled: false
        }

        // Upper left: the key light.
        Rectangle {
            x: root.width * 0.14 - width / 2 + drift.keyX
            y: root.height * 0.02 - height / 2 + drift.keyY
            width: root.span * 0.74
            height: width
            radius: width / 2
            // In light mode the chroma and lightness are chosen so the wash reads as
            // a cool blue-violet mist rather than white-on-white.
            color: Qt.hsla(root.hue, 0.62, Theme.dark ? 0.52 : 0.72,
                           Theme.dark ? 0.48 : 0.42)
        }
        // Lower right: the secondary, a touch warmer in hue.
        Rectangle {
            x: root.width * 0.94 - width / 2 + drift.fillX
            y: root.height * 0.90 - height / 2 + drift.fillY
            width: root.span * 0.62
            height: width
            radius: width / 2
            color: Qt.hsla(root.hue + 0.09, 0.58, Theme.dark ? 0.50 : 0.74,
                           Theme.dark ? 0.38 : 0.36)
        }
        // Lower left: the tertiary, shifting toward cyan.
        Rectangle {
            x: root.width * 0.04 - width / 2 + drift.rimX
            y: root.height * 0.96 - height / 2 + drift.rimY
            width: root.span * 0.52
            height: width
            radius: width / 2
            color: Qt.hsla(root.hue - 0.11, 0.60, Theme.dark ? 0.56 : 0.74,
                           Theme.dark ? 0.36 : 0.34)
        }
        // 跟手光: follows the pointer using Window's read-only mouseX/mouseY, so no
        // MouseArea is needed and no hover event is swallowed.
        Rectangle {
            x: (Window.window ? Window.window.mouseX : root.width / 2) - width / 2
            y: (Window.window ? Window.window.mouseY : root.height / 2) - height / 2
            width: root.span * 0.28
            height: width
            radius: width / 2
            opacity: Theme.motion.reduced ? 0 : (Theme.dark ? 0.9 : 0.8)
            color: Qt.hsla(root.hue, 0.55, Theme.dark ? 0.68 : 0.80,
                           Theme.dark ? 0.20 : 0.22)
        }
    }

    // 26–42 s gentle drift, matching the COUI caustic's slow breathing. Six real
    // properties only; disabled with reduced motion or on a software renderer.
    // An Item, not a QtObject: the animations below are children, and QtObject has no
    // `data` default property (putting them in one made the whole component fail to load).
    Item {
        id: drift
        property real keyX: 0
        property real keyY: 0
        property real fillX: 0
        property real fillY: 0
        property real rimX: 0
        property real rimY: 0

        NumberAnimation {
            target: drift
            property: "keyX"
            from: -0.035 * root.span; to: 0.035 * root.span
            duration: 26000; loops: Animation.Infinite
            easing.type: Easing.InOutSine; running: root.animated
        }
        NumberAnimation {
            target: drift
            property: "keyY"
            from: -0.025 * root.span; to: 0.025 * root.span
            duration: 32000; loops: Animation.Infinite
            easing.type: Easing.InOutSine; running: root.animated
        }
        NumberAnimation {
            target: drift
            property: "fillX"
            from: 0.03 * root.span; to: -0.03 * root.span
            duration: 38000; loops: Animation.Infinite
            easing.type: Easing.InOutSine; running: root.animated
        }
        NumberAnimation {
            target: drift
            property: "fillY"
            from: 0.02 * root.span; to: -0.02 * root.span
            duration: 42000; loops: Animation.Infinite
            easing.type: Easing.InOutSine; running: root.animated
        }
        NumberAnimation {
            target: drift
            property: "rimX"
            from: -0.02 * root.span; to: 0.02 * root.span
            duration: 34000; loops: Animation.Infinite
            easing.type: Easing.InOutSine; running: root.animated
        }
        NumberAnimation {
            target: drift
            property: "rimY"
            from: 0.02 * root.span; to: -0.02 * root.span
            duration: 29000; loops: Animation.Infinite
            easing.type: Easing.InOutSine; running: root.animated
        }
    }
}
