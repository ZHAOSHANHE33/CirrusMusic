pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Templates as T
import Cirrus.Theme
import Cirrus.Controls

// The player page's icon button (docs/ui/pages/player.md §1.1): no container, in the
// content color; a faint round tint on hover, and the icon shrinks while pressed.
// `text` is the accessible name and the tooltip.
//   PlayerButton { glyph: Symbols.skip_next; text: qsTr("下一首"); color: colors.content }
T.AbstractButton {
    id: control

    property string glyph
    property real iconSize: 24
    property color color
    // A translucent disc behind the icon, brightening a little under the pointer: the
    // play/pause button's shape in the Apple Music-like page. Without it the button is
    // bare and only tints on hover.
    property bool filled: false
    // The disc's color (the icon keeps `color`); 凝光 tints it with the primary.
    property color fillColor: color
    property real fillAlpha: 0.16
    // Icon FILL axis (animated); checkable buttons fill when checked.
    property real iconFill: checkable ? (checked ? 1 : 0) : 1
    property bool showToolTip: true
    // The icon grows and springs back when a press fills it (a like, expressive.md §5).
    property bool pops: false

    implicitWidth: iconSize + (filled ? 40 : 20)
    implicitHeight: iconSize + (filled ? 40 : 20)
    focusPolicy: Qt.StrongFocus
    hoverEnabled: true
    Accessible.name: text

    Spring {
        id: hover
        target: control.enabled && (control.hovered || control.down) ? 1 : 0
        spec: Theme.motion.fastEffects
    }
    Spring {
        id: press
        target: control.down ? 1 : 0
        spec: Theme.motion.fastSpatial
    }
    Pop {
        id: pop
    }
    onPressedChanged: {
        if (pops && pressed)
            pop.arm();
    }
    onIconFillChanged: {
        if (pops && iconFill >= 1)
            pop.filled();
    }
    Spring {
        id: fillSpring
        target: control.iconFill
        spec: Theme.motion.defaultEffects
    }

    background: Rectangle {
        radius: height / 2
        color: control.filled
               ? Qt.alpha(control.fillColor, control.fillAlpha + 0.06 * hover.value)
               : Qt.alpha(control.color, 0.12 * hover.value)
        // 凝光 (COUI): a hairline white edge gives the disc a glassy rim.
        border.width: control.filled && Theme.coui ? 1 : 0
        border.color: Qt.rgba(1, 1, 1, Theme.dark ? 0.20 : 0.55)

        FocusRing {
            shown: InputMode.keyboard && control.visualFocus
            containerRadius: parent.radius
            border.color: control.color
        }
    }

    contentItem: Item {
        Icon {
            anchors.centerIn: parent
            glyph: control.glyph
            size: control.iconSize
            fill: fillSpring.value
            color: control.color
            opacity: control.enabled ? 1 : 0.38
            scale: (1 - 0.12 * press.value) * pop.scale
        }
    }

    // Created on first hover and kept, so it can fade out.
    property bool hoveredOnce: false
    onHoveredChanged: if (hovered)
                          hoveredOnce = true

    Loader {
        active: control.showToolTip && control.text !== "" && control.hoveredOnce
        sourceComponent: ToolTip {
            parent: control
            text: control.text
            visible: control.hovered && !control.pressed
        }
    }
}
