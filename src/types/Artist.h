#pragma once

#include <QString>
#include <QVector>
#include "Track.h"

struct Album {
    QString id;
    QString title;
    QString artistName;
    int year = 0;
    QString coverUrl;
};

struct Artist {
    QString id;
    QString name;
    qint64 followers = 0;
    QString imageUrl;
    QVector<Track> popular;
    QVector<Album> albums;
};
