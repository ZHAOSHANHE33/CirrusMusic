// 凝光 (COUI) 封面点缀色的净化规则 (ui/theme/coui_accent.cpp):
// keep the cover's hue, clamp saturation and lightness to a readable range, and
// fall back to an invalid color for neutral / missing covers so QML uses the theme color.
#include "coui_accent.h"

#include <QColor>
#include <QTest>

#include <cmath>

using cirrus::ui::couiAccentColor;

void sameHue(const QColor& a, const QColor& b)
{
    QVERIFY(std::abs(a.hslHueF() - b.hslHueF()) < 0.01);
}

class CouiAccentTest : public QObject
{
    Q_OBJECT
  private slots:
    void invalidAndNeutralFallBack()
    {
        QVERIFY(!couiAccentColor(QColor(), false).isValid());
        QVERIFY(!couiAccentColor(QColor(0, 0, 0), true).isValid());
        QVERIFY(!couiAccentColor(QColor(255, 255, 255), false).isValid());
        QVERIFY(!couiAccentColor(QColor(128, 128, 128), true).isValid());
        // A slight cast (saturation < 0.12) has no meaningful hue.
        QVERIFY(!couiAccentColor(QColor::fromHslF(0.1, 0.11, 0.5), false).isValid());
    }

    void keepsHueAndClampsLight()
    {
        const QColor seed = QColor::fromHslF(0.58, 0.85, 0.50); // vivid blue
        const QColor light = couiAccentColor(seed, false);
        const QColor dark = couiAccentColor(seed, true);
        QVERIFY(light.isValid());
        QVERIFY(dark.isValid());
        sameHue(light, seed);
        sameHue(dark, seed);
        QVERIFY(light.hslSaturationF() >= 0.34 && light.hslSaturationF() <= 0.68);
        QVERIFY(dark.hslSaturationF() >= 0.34 && dark.hslSaturationF() <= 0.68);
        QVERIFY(light.lightnessF() >= 0.38 && light.lightnessF() <= 0.50);
        QVERIFY(dark.lightnessF() >= 0.60 && dark.lightnessF() <= 0.76);
    }

    void clampsExtremeSaturationAndLightness()
    {
        // Very dark, very pale, and very saturated covers all land in the safe window.
        const QColor seeds[] = { QColor::fromHslF(0.05, 1.0, 0.05),
                                 QColor::fromHslF(0.35, 0.15, 0.95),
                                 QColor::fromHslF(0.85, 0.9, 0.2) };
        for (const QColor& seed : seeds) {
            for (bool dark : { false, true }) {
                const QColor result = couiAccentColor(seed, dark);
                QVERIFY(result.isValid());
                sameHue(result, seed);
                QVERIFY(result.hslSaturationF() >= 0.34 && result.hslSaturationF() <= 0.68);
                QVERIFY(result.lightnessF() >= (dark ? 0.60 : 0.38)
                         && result.lightnessF() <= (dark ? 0.76 : 0.50));
            }
        }
    }

    void lowSaturationIsRaisedNotRejected()
    {
        const QColor seed = QColor::fromHslF(0.25, 0.20, 0.55);
        const QColor result = couiAccentColor(seed, false);
        QVERIFY(result.isValid());
        sameHue(result, seed);
        QVERIFY(qFuzzyCompare(result.hslSaturationF(), 0.34f));
        QVERIFY(qFuzzyCompare(result.lightnessF(), 0.50f));
    }
};

QTEST_GUILESS_MAIN(CouiAccentTest)
#include "coui_accent_test.moc"
