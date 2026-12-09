#pragma once
#include <QCryptographicHash>
#include <QFile>
#include <QHash>
#include <QMutex>
#include <QString>
#include <QUrl>

#include <optional>

namespace cirrus::domain
{
// The local files the user brought in during this session. The queue keeps their ids
// ("local:" plus a hash of the path — validMusicId() refuses those, which is the point:
// they never reach the provider, the database or a music request); this table maps one
// back to the file, so the playback layer can hand the engine a file:// source instead of
// resolving it.
//
// Session-only on purpose: nothing about where a user keeps their music is written to the
// database. A file that is gone is simply no longer found, and the load fails like any
// other unreadable source.
class LocalFiles
{
  public:
    // The id the queue and the playback commands use for this file.
    [[nodiscard]] static QString idFor(const QString& path)
    {
        const auto digest =
            QCryptographicHash::hash(QFile::encodeName(path), QCryptographicHash::Sha256);
        return QStringLiteral("local:") + QString::fromLatin1(digest.toHex().left(16));
    }

    // Whether `id` names a local file (not whether the file is still there).
    [[nodiscard]] static bool isLocal(const QString& id)
    {
        return id.startsWith(QStringLiteral("local:"));
    }

    static void add(const QString& path)
    {
        const QMutexLocker lock(&mutex());
        table().insert(idFor(path), QUrl::fromLocalFile(path));
    }

    // The file for `id`, when this session added it and it still exists.
    [[nodiscard]] static std::optional<QUrl> find(const QString& id)
    {
        const QMutexLocker lock(&mutex());
        const auto it = table().constFind(id);
        if (it == table().cend())
            return std::nullopt;
        return *it;
    }

    static void clear()
    {
        const QMutexLocker lock(&mutex());
        table().clear();
    }

  private:
    static QMutex& mutex()
    {
        static QMutex value;
        return value;
    }
    static QHash<QString, QUrl>& table()
    {
        static QHash<QString, QUrl> value;
        return value;
    }
};
} // namespace cirrus::domain
