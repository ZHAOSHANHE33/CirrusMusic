pragma ComponentBehavior: Bound
import QtQuick
import Cirrus.Theme

// 凝光 (COUI) 的「封面点缀」统一入口（设置 › 外观 › 凝光视效 / 封面点缀档位）。
// 从当前封面主色净化出点缀色，供外光晕、导航选中态与进度条使用；玻璃本体不走这里，
// 因此换歌不会让整条播放条 / 导轨闪色，灰白封面也会自动回落主题色。
//
// 档位：0 关 / 1 低 / 2 中（默认） / 3 高 / 4 极致。
// 调用方把 `level` 绑到 App.settings.couiAccentLevel；画廊可传固定值预览。
// 放在 Cirrus.Theme 模块，使 Cirrus.Controls（导航导轨）与 Cirrus.Components 共用。
Item {
    id: root

    property int level: 2
    readonly property int effectiveLevel: Math.max(0, Math.min(4, root.level))
    readonly property bool enabled: Theme.coui && effectiveLevel > 0
    // 无效 QColor（无封面或灰白封面）在 QML 中 alpha 为 0。
    readonly property color accent: Theme.couiAccent(Theme.coverPalette.seed, Theme.dark)

    property color color: root.enabled && accent.a > 0.001 ? accent : Theme.color.primary
    // 光晕 / 混色的可见强度，随档位递增。
    readonly property real strength: root.enabled
        ? [0, 0.35, 0.55, 0.80, 1.0][effectiveLevel] : 0
    // 各档位启用的点缀范围（见设置页说明）。
    readonly property bool tintSeek: root.enabled && effectiveLevel >= 1
    readonly property bool tintRail: root.enabled && effectiveLevel >= 2
    readonly property bool tintSide: root.enabled && effectiveLevel >= 3
    readonly property bool tintPlayer: root.enabled && effectiveLevel >= 4

    // 切歌 / 调档时柔和过渡，不硬跳色。
    Behavior on color {
        ColorAnimation {
            duration: Theme.motion.reduced ? 0 : 420
            easing.type: Easing.InOutQuad
        }
    }
}
