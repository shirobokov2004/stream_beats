#pragma once

#include <QString>
#include <QVector>
#include "../types/Track.h"
#include "../types/Playlist.h"
#include "../types/Artist.h"

struct Genre {
    QString name;
    QString color;
    QString thumbnailUrl;
};

// Central hardcoded mock dataset. Swap this file for a real data source
// (network/database) when replacing the mock backend; controllers only
// depend on the accessor functions declared here.
namespace MockData {

QVector<Track> allTracks();
QVector<Playlist> playlists();
QVector<Artist> artists();
QVector<Album> newReleases();
QVector<Genre> genres();

Track trackById(const QString &id);
Playlist playlistById(const QString &id);
Artist artistById(const QString &id);

} // namespace MockData
