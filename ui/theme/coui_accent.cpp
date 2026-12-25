#include "coui_accent.h"

#include <algorithm>

namespace cirrus::ui
{

QColor couiAccentColor(const QColor& seed, bool dark)
{
    if (!seed.isValid() || seed.alphaF() <= 0.0f)
        return {};
    const qreal hue = seed.hslHueF();
    const qreal saturation = seed.hslSaturationF();
    // A near-neutral cover has no meaningful hue: tinting it would invent one.
    if (saturation < 0.12)
        return {};
    const qreal clampedSaturation = std::clamp<qreal>(saturation, 0.34, 0.68);
    const qreal lightness = dark ? std::clamp<qreal>(seed.lightnessF(), 0.60, 0.76)
                                 : std::clamp<qreal>(seed.lightnessF(), 0.38, 0.50);
    return QColor::fromHslF(hue, clampedSaturation, lightness);
}

} // namespace cirrus::ui
