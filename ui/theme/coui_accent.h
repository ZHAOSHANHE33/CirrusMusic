#pragma once

#include <QColor>

namespace cirrus::ui
{

// 凝光 (COUI) 封面点缀色净化：保留当前封面主色的色相，把饱和度与明度钳在
// 既显色又不刺眼的区间（与 md3Music-coui 的 couiCoverAccentFrom 一致），
// 供外光晕、导航选中态和进度条等「点缀」使用 —— 玻璃本体仍走主题配色。
//
// 无有效颜色或近乎灰白（饱和度 < 0.12）时返回无效 QColor，调用方回落主题色，
// 避免黑白封面染出莫名其妙的红/绿。
[[nodiscard]] QColor couiAccentColor(const QColor& seed, bool dark);

} // namespace cirrus::ui
