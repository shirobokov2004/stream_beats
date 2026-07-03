#pragma once

#include <QString>
#include <QVector>
#include "Track.h"

struct Playlist {
    QString id;
    QString title;
    QString description;
    QString coverUrl;
    QString ownerName;
    QVector<Track> tracks;

    int trackCount() const { return tracks.size(); }
    int totalDurationMs() const {
        int total = 0;
        for (const auto &t : tracks) total += t.durationMs;
        return total;
    }
};
