pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Effects
import Cirrus.Theme

// 凝光 (COUI) backdrop (设置 › 外观 › 凝光视效): a deep, clean surface with a few large,
// soft lights in the theme's primary, secondary and tertiary. The glass panel, rail and
// mini player above it take its colors, so the lights show through them. Blurred once as
// a layer and still (no animation), so it also suits reduced motion.
Item {
    id: root

    visible: Theme.coui

    Rectangle {
        anchors.fill: parent
        color: Theme.color.surfaceContainer
    }

    Item {
        anchors.fill: parent
        layer.enabled: root.visible
        layer.effect: MultiEffect {
            blurEnabled: true
            blurMax: 64
            blur: 1
            autoPaddingEnabled: false
        }

        // The primary, upper left; the secondary, lower right; the tertiary, lower left.
        Rectangle {
            x: root.width * 0.18 - width / 2
            y: root.height * 0.05 - height / 2
            width: Math.max(root.width, root.height) * 0.6
            height: width
            radius: width / 2
            color: Qt.alpha(Theme.color.primary, Theme.dark ? 0.5 : 0.34)
        }
        Rectangle {
            x: root.width * 0.94 - width / 2
            y: root.height * 0.92 - height / 2
            width: Math.max(root.width, root.height) * 0.5
            height: width
            radius: width / 2
            color: Qt.alpha(Theme.color.secondary, Theme.dark ? 0.34 : 0.24)
        }
        Rectangle {
            x: root.width * 0.06 - width / 2
            y: root.height * 0.98 - height / 2
            width: Math.max(root.width, root.height) * 0.42
            height: width
            radius: width / 2
            color: Qt.alpha(Theme.color.tertiary, Theme.dark ? 0.42 : 0.26)
        }
    }
}
