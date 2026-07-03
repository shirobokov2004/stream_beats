#pragma once

#include <QObject>
#include <qqmlintegration.h>
#include <QQmlEngine>
#include <QJSEngine>
#include "../models/PlaylistModel.h"
#include "../models/AlbumModel.h"
#include "../models/ArtistModel.h"

class LibraryController : public QObject {
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(PlaylistModel *playlists READ playlists CONSTANT)
    Q_PROPERTY(AlbumModel *albums READ albums CONSTANT)
    Q_PROPERTY(ArtistModel *artists READ artists CONSTANT)

public:
    explicit LibraryController(QObject *parent = nullptr);

    static LibraryController *create(QQmlEngine *, QJSEngine *);

    PlaylistModel *playlists() const { return m_playlists; }
    AlbumModel *albums() const { return m_albums; }
    ArtistModel *artists() const { return m_artists; }

    Q_INVOKABLE void openPlaylist(const QString &id);
    Q_INVOKABLE void openArtist(const QString &id);

signals:
    void openPlaylistRequested(const QString &id);
    void openArtistRequested(const QString &id);

private:
    PlaylistModel *m_playlists;
    AlbumModel *m_albums;
    ArtistModel *m_artists;
};
