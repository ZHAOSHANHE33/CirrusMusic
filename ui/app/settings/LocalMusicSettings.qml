import QtQuick
import Cirrus.Theme
import Cirrus.Presentation

// 本地音乐：硬盘上的音频文件，和云曲库分开（docs/ui/pages/settings.md）。全关时行为
// 与以前完全一致——拖放不接管，文件关联也不写入。
SettingsGroup {
    title: qsTr("本地音乐")
    glyph: Symbols.folder
    hue: "green"

    SwitchSetting {
        text: qsTr("启用本地音乐")
        supportingText: qsTr("把 mp3、flac 等文件拖进窗口就能播放，不经过网易云")
        value: App.settings.localMusic
        onSwitched: value => App.settings.localMusic = value
    }
    SwitchSetting {
        shown: App.settings.localMusic
        text: qsTr("在线匹配歌词与封面")
        supportingText: qsTr("按标题和歌手在网易云里找同一首歌，借用它的封面和歌词；找不到时用文件自带的")
        value: App.settings.localMatchOnline
        onSwitched: value => App.settings.localMatchOnline = value
    }
    SwitchSetting {
        shown: App.settings.localMusic
        text: qsTr("设为默认音乐播放器")
        supportingText: qsTr("双击 mp3 等文件时用 Cirrus 打开。只改当前用户的文件关联，关掉即还原")
        value: App.settings.localDefaultPlayer
        onSwitched: value => App.settings.localDefaultPlayer = value
    }
}
