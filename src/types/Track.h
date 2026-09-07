#pragma once

#include <QString>
#include <QUrl>

struct Track {
    QString id;
    QString title;
    QString artist;
    QString album;
    int durationMs = 0;
    QString coverUrl;
    // TODO: clear in future
    QUrl url;//("http://localhost:8080/stream/track.mp3");
};
