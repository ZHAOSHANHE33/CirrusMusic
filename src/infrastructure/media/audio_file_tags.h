#pragma once
#include "domain/music/cloud_upload_types.h"

#include <QByteArray>

namespace cirrus::media
{
// Title, artist, album and bitrate of a local audio file, from its container's metadata
// (FFmpeg demuxers for audio formats only, local files only, nothing decoded). Leaves what
// it can't read as it was. Blocking: call off the event loop (the cloud upload's read step).
void readAudioFileTags(const QString& path, domain::CloudFileFacts& facts);

// What a file of the user's own tells about itself (settings › 本地音乐): the same tags,
// plus its duration and the picture inside it. `title` and `artist` are empty when the file
// has none — the caller falls back to the file name. Blocking, local files only.
struct LocalAudioFacts {
    QString title, artist, album;
    std::optional<qint64> durationMs;
    QByteArray cover; // the embedded picture, still encoded (jpeg/png); empty when none
    QString lyrics;   // unsynchronized lyrics tagged in the file (USLT/LYRICS); may be empty
};
LocalAudioFacts readLocalAudioFacts(const QString& path);
} // namespace cirrus::media
