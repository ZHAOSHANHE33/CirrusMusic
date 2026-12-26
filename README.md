<p align="center"><img src="ui/app/icons/cirrus-256.png" width="128" alt="Cirrus"></p>

<p align="center">
  <a href="https://github.com/Guang233/CirrusMusic/stargazers"><img alt="Stars" src="https://img.shields.io/github/stars/Guang233/CirrusMusic?style=flat-square&logo=github" /></a>
  <a href="https://github.com/Guang233/CirrusMusic/releases"><img alt="Release" src="https://img.shields.io/github/v/release/Guang233/CirrusMusic?style=flat-square" /></a>
  <a href="https://github.com/Guang233/CirrusMusic/releases"><img alt="Downloads" src="https://img.shields.io/github/downloads/Guang233/CirrusMusic/total?style=flat-square" /></a>
  <a href="https://www.qt.io/"><img alt="Qt" src="https://img.shields.io/badge/Qt-6.10%2B-41CD52?style=flat-square&logo=qt&logoColor=white" /></a>
  <a href="https://github.com/Guang233/CirrusMusic"><img alt="Upstream" src="https://img.shields.io/badge/upstream-Guang233%2FCirrusMusic-1f6feb?style=flat-square&logo=github" /></a>
</p>

# Cirrus

> **本仓库是 [Guang233/CirrusMusic](https://github.com/Guang233/CirrusMusic) 的个人构建分支。**
> 原项目与其作者 **[Guang233](https://github.com/Guang233)** —— 代码、界面设计、文档、打包与 CI 几乎全部出自他手，
> 这里只按个人口味改了几处字体、包体和播放页细节。**请优先使用原版、给原仓库点 Star；本仓库的问题不要报给上游。**

## 本构建做了什么

| # | 改动 | 具体做法 | 效果 |
| --- | --- | --- | --- |
| 1 | **界面字体** | MiSans VF → OPPO Sans 4.0，用 fontTools 子集化为 GB2312 全部 7445 个字符 + ASCII/Latin-1/标点/箭头/全角形式，保留 `fvar` 可变字重轴（100–700）与 `kern`/`liga` 等排版特性 | 字体资源 **19.2 MB → 4.4 MB** |
| 2 | **正文字重** | `fonts.cpp` 里 CSS 字重到 `wght` 的映射重写：正文（400）落在 **460**，其余按比例插值 | 默认字重比 Regular 略粗一档，正文更厚实 |
| 3 | **Windows 包瘦身** | 打包时移除从未加载的内容：FluentWinUI3/Imagine/Universal/Fusion/Windows/NativeStyle 六套 Qt 控件风格、`opengl32sw.dll`（Mesa 软件渲染）、`dxcompiler.dll` + `dxil.dll`（D3D12 着色器编译器）；保留 Material/Basic 样式与 `d3dcompiler_47.dll` | setup **59.6 → 39.5 MB**（-33.6%），zip **79.0 → 51.7 MB**（-34.5%） |
| 4 | **播放页质感** | 默认背景由「流光」改为「模糊封面」；播放/暂停键加圆形半透明底（`PlayerButton.filled`）；封面圆角改为边长 2.2% 的自适应值 | 更接近 Apple Music 播放页的观感 |
| 5 | **构建流程** | vcpkg 依赖缓存加了「失败也保存」；artifact 保留 1 天（防 500 MB 存储上限）；`ci.yml` 对字体/文档/打包目录做 `paths-ignore`；push 自动出 Windows 包 | 单次构建从约 80 分钟降到约 25 分钟，存储不再堆积 |
| 6 | **上游同步** | 新增 `sync-upstream.yml`，每夜自动合并上游 `master`，冲突时只告警、不推送 | 不会被上游甩下，也不会构建坏掉 |
| 7 | **本地音乐**（默认关） | 拖入或双击音频文件即播；标题/歌手/时长/封面读文件自身，歌词读同名 `.lrc`；可设为默认播放器（只写 HKCU）。**不联网匹配**，没有就显示占位 | 原版只能在线播放，这一条是新增能力 |
| 8 | **凝光视效**（默认关） | 设置 › 外观 › 凝光视效：低彩度冷色表面、玻璃面板/导航栏/播放条、柔光背景、主色封面光晕与主色进度条（参考 md3Music-coui） | 可选皮肤，关闭时与 Material 外观一致 |

> 为什么不是 MiSans：它的字体许可要求「不得修改」，因此无法子集化，只能以 19.2 MB 原样嵌入可执行文件。换成可子集化的 OPPO Sans 后，字体部分直接省下 14.7 MB。细节见 [ui/theme/fonts/README.md](ui/theme/fonts/README.md)。

### 本地音乐

设置 › 本地音乐，默认关闭，打开后才有下面的行为：

- 把 mp3 / flac / wav / m4a / aac / ogg / opus 拖进窗口即播（整个窗口都接受拖放，文件夹与其他文件不接管）；
- 「设为默认音乐播放器」只写当前用户的文件关联，关掉即还原；程序已在运行时，双击文件会转交给已运行的那个窗口播放；
- 标题、歌手、专辑、时长、封面全部取自文件本身（标签 + 内嵌图），没有标题就用文件名；歌词读同名 `.lrc`，其次读文件内嵌的歌词；
- **不做在线匹配**：文件里没有的信息就空着，不拿别的歌的封面和歌词来凑；
- 本地歌曲只在本会话有效，不写数据库、不进云曲库，也不参与听歌上报。

### 凝光视效

设置 › 外观 › 凝光视效，默认关闭。打开后立即生效：

- 表面色阶换成低彩度、固定明度的干净配色（深色近黑藏青、浅色纸白），主题色来源不变；
- 主面板、导航栏、迷你播放条与右侧播放面板变为半透明玻璃 + 细白描边，露出窗口底层的柔光；
- 播放页叠加主色柔光、封面主色光晕、主色播放圆盘与主色进度条；
- 光效是静态的，无持续动画，兼容「减少动态效果」。关闭即完全恢复 Material 外观。

### 与上游同步

本仓库是在上游历史基础上独立维护的（不是 GitHub 的 fork —— fork 不能改名，且公开 fork 无法再转私有）。
`.github/workflows/sync-upstream.yml` 每天北京时间 04:00 自动把上游 `master` 合进来，也可以在 Actions 里手动触发「Sync upstream」。
合并冲突时任务不中断，会在运行摘要里提示需要人工处理；冲突处原则上保留本仓库的字体、打包与播放页改动。

---

**Cirrus is an unofficial desktop client for NetEase Cloud Music, built with C++ and Qt Quick, made for Linux first.** It streams, caches and plays music with its own gapless audio engine, shows word-by-word lyrics, and keeps your playlists, likes and listening history in sync with your NetEase account. The interface follows Material 3 Expressive and works fully from the keyboard. The app is in Chinese.

---

Cirrus 是一个非官方的网易云音乐桌面客户端，用 C++ 和 Qt Quick 编写，优先面向 Linux。

![首页](packaging/screenshots/home-dark.png)

| 侧边播放器 | 播放页（Material 风格） |
| --- | --- |
| ![侧边播放器](packaging/screenshots/side-player.png) | ![播放页（Material 风格）](packaging/screenshots/player-material.png) |

| 播放页（亮色） | 播放页（暗色） |
| --- | --- |
| ![播放页（亮色）](packaging/screenshots/player-light.png) | ![播放页（暗色）](packaging/screenshots/player-dark.png) |

## 功能

- **发现与搜索**：推荐歌单、歌单分类、排行榜、歌手、新碟，每日推荐与私人 FM；搜索歌曲、歌手、专辑、歌单、播客和声音。
- **音乐库**：创建和收藏的歌单、我喜欢的音乐、收藏的专辑和歌手、最近播放、听歌排行；红心、收藏歌单、关注、新建歌单。
- **云盘**：播放、查找云盘里的歌，看已用空间；上传本地音乐（可以直接拖进来，服务器已有的文件秒传），删除、纠错、取消关联。
- **播放**：自己的音频引擎，边下边播、精确跳转，歌曲缓存可设上限；音质选择、音量均衡；歌曲之间可以无缝衔接，或用智能混音按节拍和调性过渡。
- **播客**：播放播客里的节目和声音，收听记录同步到网易云。
- **播放页**：两种风格：随封面变化的流光背景，或整页取封面颜色的 Material 风格；逐字歌词、翻译和注音，可拖动排序的播放队列。
- **侧边播放器**：悬浮播放条可以停靠到窗口右侧，显示封面、播放控制，以及歌词或接下来的歌曲；播放条上的按钮可以自己选。
- **一起听**：和好友（网易云音乐 App 或 Cirrus）一起听同一份歌单，换歌、暂停、拖动进度互相同步。
- **听歌记录**：同步到网易云的最近播放、听歌排行和听歌足迹；另有本地的听歌统计看板。
- **分享**：复制歌单、专辑、歌手、播客、用户或歌曲的链接，文案可以自己改。
- **桌面集成**：
  - 媒体键和系统媒体控制（MPRIS）、托盘、单实例；
  - 播放时可以不自动锁屏、不熄屏（默认关闭，跟随上游 0.7.0）；
  - 网页上的“在客户端打开”交给 Cirrus 打开（Linux 默认，Windows 安装时可选）；
  - 可以把播放状态和带时间的歌词提供给桌面歌词、状态栏等程序（Linux，默认关闭，见[下文](#给其他程序读取播放状态)）；
  - 配色跟随封面或自选主题色，亮色和暗色；
  - 有新版本时提示（向 GitHub 查询，可关闭）。
- **登录**：扫码、手机号（验证码或密码）、邮箱；登录状态保存在系统钥匙串里。

## 安装

从 [Releases](https://github.com/Guang233/CirrusMusic/releases) 下载：

| 系统 | 文件 | 安装 |
| --- | --- | --- |
| Ubuntu 22.04 / Debian 12 及更新 | `cirrus_<版本>_amd64.deb` | `sudo apt install ./cirrus_<版本>_amd64.deb` |
| 其他 Linux（x86_64，glibc ≥ 2.35） | `Cirrus-<版本>-x86_64.AppImage` | `chmod +x Cirrus-*.AppImage`，然后直接运行 |
| Windows 10 / 11 | `Cirrus-<版本>-windows-x64-setup.exe` | 运行安装程序；或用免安装的 `Cirrus-<版本>-windows-x64.zip`，解压即用 |
| macOS 15 及更新（Apple Silicon，预览） | `Cirrus-<版本>-macos-arm64.dmg` | 打开 dmg，把 Cirrus 拖进“应用程序” |

- deb 和 AppImage 自带 Qt 和 FFmpeg，不依赖系统里的版本。
- 登录状态保存在系统钥匙串里（GNOME Keyring、KWallet 等）。没有钥匙串服务时也能用，但每次启动都要重新登录。
- Windows 安装包没有签名，第一次运行时 SmartScreen 可能会拦下：点“更多信息 → 仍要运行”。
- macOS 版是预览版，还没有在真机上充分测试，只支持 Apple Silicon。它没有经过 Apple 公证，第一次打开会被系统拦下：到 系统设置 › 隐私与安全性 里点“仍要打开”，或在终端执行 `xattr -dr com.apple.quarantine /Applications/Cirrus.app`。
- Arch Linux：还没有上传到 AUR，可以用仓库里的 [PKGBUILD](packaging/aur/PKGBUILD) 打包安装（用系统的 Qt 从源码编译）：

  ```bash
  git clone https://github.com/Guang233/CirrusMusic.git
  cd CirrusMusic/packaging/aur && makepkg -si
  ```

## 从源码构建

需要：

- CMake 3.24+、Ninja、支持 C++20 的编译器（GCC 12 及更新，或较新的 Clang）
- Qt 6.10+：Core、Gui、Qml、Quick、Multimedia、Network、Sql、DBus、ShaderTools，以及 Wayland 和 Image Formats 模块
- OpenSSL 3、zlib、zstd、FFmpeg（libavcodec、libavformat、libswresample）、[QtKeychain](https://github.com/frankosterfeld/qtkeychain)（Qt 6 版）

Arch Linux 上：

```bash
sudo pacman -S --needed cmake ninja qt6-base qt6-declarative qt6-multimedia qt6-wayland \
    qt6-imageformats qt6-shadertools qtkeychain-qt6 ffmpeg openssl zlib zstd
```

构建并运行：

```bash
cmake --preset linux-release
cmake --build --preset linux-release --target appCirrusMusic
./build/linux-release/appCirrusMusic
```

用 Qt 官方安装器装的 Qt：复制 `CMakeUserPresets.json.example` 为 `CMakeUserPresets.json`，填上 Qt 的路径，改用 `linux-release-local` 预设。开发、测试和代码结构见 [CONTRIBUTING.md](CONTRIBUTING.md)，打包见 [packaging/README.md](packaging/README.md)。

## 数据存放位置

以下是 Linux 上的位置；Windows 和 macOS 上在系统的用户数据目录里。

| 内容 | 位置 |
| --- | --- |
| 设置 | `~/.config/Cirrus/` |
| 播放队列、本地听歌记录 | `~/.local/share/Cirrus/` |
| 封面和歌曲缓存 | `~/.cache/Cirrus/`（可在 设置 › 存储 里清除） |
| 日志 | `~/.local/state/Cirrus/logs/` |
| 登录状态 | 系统钥匙串，名为 `com.guang233.Cirrus` |

## 给其他程序读取播放状态

在 Linux 上打开 设置 › 窗口与系统 › 向其他程序提供播放状态 后，同一用户的其他程序可以通过本机的 Unix 套接字读取：

- 正在播放的歌（歌名、歌手、专辑）、进度和播放状态；
- 歌词：原文、翻译、罗马音，各有逐行和逐字，还有当前唱到的行和字。

这个接口只读，不能控制播放（控制请用 MPRIS），也不会因此多发任何网络请求。适合用来做桌面歌词、waybar/polybar 的状态栏模块、OBS 叠加层等。协议说明和一个只用 Python 标准库的示例客户端见 [tools/now-playing](tools/now-playing/README.md)：

```bash
python3 tools/now-playing/cirrus_now_playing.py          # 每首歌一行标题，每句歌词一行
python3 tools/now-playing/cirrus_now_playing.py --once   # 打印一份快照（JSON）
```

## 反馈问题

欢迎在 [Issues](https://github.com/Guang233/CirrusMusic/issues) 报告问题。遇到播放失败、加载不出来之类的情况，请在 **设置 › 诊断** 里生成一个诊断包附上：里面有日志和系统信息，不含账号凭据。

## 声明

- Cirrus 是个人开发的第三方客户端，与网易云音乐及网易公司没有任何关系，也未获得其授权或认可。“网易云音乐”是网易公司的商标。
- 音乐、歌词、封面等内容的版权归网易云音乐及各自的权利人所有。Cirrus 不提供、不存储也不分发这些内容，只播放你的账号本来就能播放的歌曲。
- 本项目仅供学习和个人使用，请勿用于商业用途。

## 致谢

- **[Guang233](https://github.com/Guang233)** —— Cirrus 的作者，也是这个项目里几乎所有东西的创造者：C++/Qt Quick 的界面、自研 gapless 音频引擎、逐字歌词、云盘、一起听、打包与 CI。本仓库的代码、设计与文档都来自他的 [CirrusMusic](https://github.com/Guang233/CirrusMusic)，这里仅做了字体、包体和播放页三处个人定制。**没有他就没有这个项目 —— 请给原仓库点 Star，并优先使用原版。**
- **Thanks to [Guang233](https://github.com/Guang233) for Cirrus.** Everything here is his work; this repository only swaps the bundled font, trims the Windows package and polishes the player page. Please use and support the upstream project.
- [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland)（illogical-impulse）：界面里的许多控件借鉴了它的设计。
- [NeteaseCloudMusicApiEnhanced/api-enhanced](https://github.com/NeteaseCloudMusicApiEnhanced/api-enhanced)：本项目的大部分接口来源于此。
- OPPO Sans 与 Material Symbols 的字体作者与许可见 [ui/theme/fonts/README.md](ui/theme/fonts/README.md)。

## 许可证

[MIT](LICENSE)。安装包附带的第三方软件（Qt、FFmpeg、QtKeychain、OPPO Sans 字体、Material Symbols 等）及其许可证见 [packaging/THIRD-PARTY-NOTICES.md](packaging/THIRD-PARTY-NOTICES.md)。

## Star History

<p align="center">
  <a href="https://star-history.com/#Guang233/CirrusMusic&Date">
    <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=Guang233/CirrusMusic&type=Date" />
  </a>
</p>
