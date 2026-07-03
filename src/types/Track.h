#pragma once

#include <QString>

struct Track {
    QString id;
    QString title;
    QString artist;
    QString album;
    int durationMs = 0;
    QString coverUrl;
};
