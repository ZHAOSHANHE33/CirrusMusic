# 随包字体

文字默认使用 OPPO Sans 4.0，图标使用 Material Symbols（见 `docs/ui/README.md` §4.2、UQ-03）。图标字体由 `tools/ui/prepare_fonts.py` 从固定上游版本获取并校验 SHA-256；文字字体随仓库提供，不经过该脚本。修改图标集合时编辑 `symbols.txt` 后重新运行该脚本，它会同时重新生成 `../Symbols.qml`。

| 文件 | 上游 | 版本 | 许可 | 是否修改 |
| --- | --- | --- | --- | --- |
| `MaterialSymbolsRounded.ttf` | [google/material-design-icons](https://github.com/google/material-design-icons/tree/737e3324305806514d7909874fa1818ae1808232/variablefont) `variablefont/MaterialSymbolsRounded[FILL,GRAD,opsz,wght].ttf`，提交 `737e3324` | 2.973 | Apache License 2.0，见 `MaterialSymbols-LICENSE` | **已修改**：用 fontTools 裁剪为 `symbols.txt` 列出的字形，并移除 OpenType 布局特性（不再支持连字输入）；保留全部可变轴 |

| `OPPOSans40.ttf` | OPPO Sans 4.0（OPPO 官方发布的可变字体 `OPPO Sans 4.0.ttf`，族名 `OPPO Sans 4.0`，PostScript 名 `OPPOSans40`） | 4.0 | OPPO Sans 字体许可协议，见 `OPPOSans-LICENSE.txt` | **已修改**：用 fontTools 子集化，见下 |

## 文字字体的子集化

原始 `OPPO Sans 4.0.ttf` 是 21.7 MB、29422 个字形的可变字体（`wght` 轴 100–700），其中汉字 20976 个。原样随包太大，本构建把它子集化为 **4.44 MB / 7534 个字形**：

- GB2312 全部 7445 个字符（6763 个汉字 + 符号区）；
- ASCII、Latin-1、通用标点（U+2000–206F）、箭头与数学符号、Enclosed Alphanumerics 与几何图形、CJK 标点（U+3000–303F）、全角形式（U+FF00–FFEF）；
- 保留 `kern`/`liga`/`clig`/`calt`/`mark`/`mkmk` 布局特性和完整的 `name` 表（族名必须正确），保留 `fvar`/`gvar`（可变字重）。

子集外的字符（GBK 扩展区生僻字、韩文、emoji 等）由 Qt 回退到系统字体显示，不会出现豆腐块。

`wght` 轴为 100–700 无级调节，CSS 字重到轴值的映射见 `../fonts.cpp`：正文（400）映射到 **460**，比字体自带的 Regular 略粗一档——默认的 400 在 Windows 上偏细，正文最明显。

## 为什么不再是 MiSans

上游 Cirrus 使用小米 MiSans VF（19.16 MB）。MiSans 的字体知识产权许可协议要求**不得修改**，因此不能子集化，只能原样嵌进可执行文件。本构建改用 OPPO Sans 4.0 并子集化，字体部分的包体从 19.2 MB 降到 4.4 MB。

注意：子集化属于对字体的修改。若要把本构建的安装包公开分发（而不是自用），请先确认 OPPO Sans 许可对修改版再分发的条款，或改回未经修改的原始字体文件。

## 曾评估、未打包的文字字体

| 字体 | 来源 | 许可 | 备注 |
| --- | --- | --- | --- |
| MiSans 4.009（小米） | `https://hyperos.mi.com/font-download/MiSans.zip` 内 `MiSans/可变字体/MiSansVF.ttf`，SHA-256 `0ddef906…` | MiSans 字体知识产权许可协议 | 上游默认字体，19.16 MB。许可禁止修改，无法子集化 |
| Google Sans Flex 4.005 | google/fonts 提交 `a0e3dbcd`，约 4.1 MB | OFL-1.1，另有商标说明 | 只覆盖 535 个拉丁字符 |
| HarmonyOS Sans SC 2.400（华为） | 维护者下载的字体包，7 个静态字重，共约 57 MB | 字体包和名字表里都没有许可文本 | 行高 1.17 em，x 高度 0.50；没有可变字重轴 |
| Noto Sans SC（可变） | google/fonts `ofl/notosanssc/NotoSansSC[wght].ttf`，约 17.8 MB | OFL-1.1 | 中文显示统一的方案，未下载 |
