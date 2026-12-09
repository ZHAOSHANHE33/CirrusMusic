#include "file_associations.h"

#include "logging/log.h"

#include <QCoreApplication>
#include <QSettings>
#include <QStringList>

namespace cirrus::ui::FileAssociations
{
namespace
{
constexpr auto kProgId = "CirrusMusic.audio";
// The formats the engine opens; the same list Main.qml accepts a drop of.
const QStringList kExtensions = {
    QStringLiteral(".mp3"),  QStringLiteral(".flac"), QStringLiteral(".wav"),
    QStringLiteral(".m4a"),  QStringLiteral(".aac"),  QStringLiteral(".ogg"),
    QStringLiteral(".opus"),
};
} // namespace

void apply(bool enabled)
{
#if defined(Q_OS_WIN)
    // The current user's classes only: no admin rights, and nothing that changes the
    // machine for other people. A trailing slash is QSettings' spelling of the default
    // value of a key.
    QSettings classes(QStringLiteral("HKEY_CURRENT_USER\\Software\\Classes"),
                      QSettings::NativeFormat);
    QString exe = QCoreApplication::applicationFilePath();
    exe.replace(u'/', u'\\');

    if (enabled) {
        classes.setValue(QStringLiteral("%1/").arg(QLatin1String(kProgId)),
                         QStringLiteral("Cirrus 音频"));
        classes.setValue(QStringLiteral("%1/shell/open/command/").arg(QLatin1String(kProgId)),
                         QStringLiteral("\"%1\" \"%2\"").arg(exe, QStringLiteral("%1")));
        for (const auto& extension : kExtensions)
            classes.setValue(extension + QStringLiteral("/"), QLatin1String(kProgId));
        classes.sync();
        log::info(lcUi, "local.associations",
                  {{"enabled", true}, {"exe", exe}, {"extensions", kExtensions.size()}});
        return;
    }

    // Off: remove ours, and leave an extension alone when its value is not ours (the user
    // chose something else meanwhile, or another player set it).
    for (const auto& extension : kExtensions) {
        if (classes.value(extension + QStringLiteral("/")).toString() ==
            QLatin1String(kProgId))
            classes.remove(extension);
    }
    classes.remove(QLatin1String(kProgId));
    classes.sync();
    log::info(lcUi, "local.associations", {{"enabled", false}});
#else
    Q_UNUSED(enabled);
#endif
}
} // namespace cirrus::ui::FileAssociations
