#include "LibraryController.h"
#include "../mockdata/MockData.h"

LibraryController::LibraryController(QObject *parent)
    : QObject(parent)
    , m_playlists(new PlaylistModel(this))
    , m_albums(new AlbumModel(this))
    , m_artists(new ArtistModel(this)) {
    m_playlists->setPlaylists(MockData::playlists());
    m_albums->setAlbums(MockData::newReleases());
    m_artists->setArtists(MockData::artists());
}

LibraryController *LibraryController::create(QQmlEngine *, QJSEngine *) {
    return new LibraryController;
}

void LibraryController::openPlaylist(const QString &id) {
    emit openPlaylistRequested(id);
}

void LibraryController::openArtist(const QString &id) {
    emit openArtistRequested(id);
}
