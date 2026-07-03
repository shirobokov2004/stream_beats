#include "SearchController.h"
#include "../mockdata/MockData.h"
#include "PlayerController.h"

SearchController::SearchController(QObject *parent)
    : QObject(parent)
    , m_genres(new GenreModel(this))
    , m_trackResults(new TrackModel(this))
    , m_playlistResults(new PlaylistModel(this))
    , m_artistResults(new ArtistModel(this)) {
    m_genres->setGenres(MockData::genres());
}

SearchController *SearchController::create(QQmlEngine *, QJSEngine *) {
    return new SearchController;
}

void SearchController::setSearchText(const QString &v) {
    if (m_searchText == v) return;
    m_searchText = v;
    emit searchTextChanged();
    search(v);
}

void SearchController::search(const QString &text) {
    if (m_searchText != text) {
        m_searchText = text;
        emit searchTextChanged();
    }

    if (text.trimmed().isEmpty()) {
        m_currentTrackResults.clear();
        m_trackResults->setTracks({});
        m_playlistResults->setPlaylists({});
        m_artistResults->setArtists({});
        if (m_hasResults) { m_hasResults = false; emit hasResultsChanged(); }
        return;
    }

    QVector<Track> tracks;
    for (const auto &t : MockData::allTracks())
        if (t.title.contains(text, Qt::CaseInsensitive) || t.artist.contains(text, Qt::CaseInsensitive))
            tracks.append(t);

    QVector<Playlist> playlists;
    for (const auto &p : MockData::playlists())
        if (p.title.contains(text, Qt::CaseInsensitive))
            playlists.append(p);

    QVector<Artist> artists;
    for (const auto &a : MockData::artists())
        if (a.name.contains(text, Qt::CaseInsensitive))
            artists.append(a);

    m_currentTrackResults = tracks;
    m_trackResults->setTracks(tracks);
    m_playlistResults->setPlaylists(playlists);
    m_artistResults->setArtists(artists);

    const bool has = !tracks.isEmpty() || !playlists.isEmpty() || !artists.isEmpty();
    if (has != m_hasResults) { m_hasResults = has; emit hasResultsChanged(); }
}

void SearchController::playTrack(int index) {
    if (index < 0 || index >= m_currentTrackResults.size()) return;
    PlayerController::instance()->playQueue(m_currentTrackResults, index);
}
