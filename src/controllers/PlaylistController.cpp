#include "PlaylistController.h"
#include "../mockdata/MockData.h"
#include "../util/Format.h"

PlaylistController::PlaylistController(QObject *parent)
    : QObject(parent)
    , m_tracks(new TrackModel(this)) {
    connect(PlayerController::instance(), &PlayerController::trackChanged,
            this, &PlaylistController::syncPlayingIndicator);
    load(QStringLiteral("pl-chill"));
}

PlaylistController *PlaylistController::create(QQmlEngine *, QJSEngine *) {
    return new PlaylistController;
}

QString PlaylistController::trackCountText() const {
    return QStringLiteral("%1 songs").arg(m_trackCount);
}

QString PlaylistController::durationText() const {
    int totalMinutes = m_totalDurationMs / 60000;
    if (totalMinutes < 60) return QStringLiteral("%1 min").arg(totalMinutes);
    int hours = totalMinutes / 60;
    int minutes = totalMinutes % 60;
    return QStringLiteral("%1 hr %2 min").arg(hours).arg(minutes);
}

void PlaylistController::load(const QString &id) {
    const Playlist pl = MockData::playlistById(id);
    m_id = pl.id;
    m_title = pl.title;
    m_description = pl.description;
    m_ownerName = pl.ownerName;
    m_coverUrl = pl.coverUrl;
    m_trackCount = pl.trackCount();
    m_totalDurationMs = pl.totalDurationMs();
    m_currentTracks = pl.tracks;
    m_isLiked = false;
    m_tracks->setTracks(m_currentTracks);
    syncPlayingIndicator();
    emit playlistChanged();
    emit isLikedChanged();
}

void PlaylistController::play() {
    if (m_currentTracks.isEmpty()) return;
    PlayerController::instance()->playQueue(m_currentTracks, 0);
}

void PlaylistController::playTrack(int index) {
    if (index < 0 || index >= m_currentTracks.size()) return;
    PlayerController::instance()->playQueue(m_currentTracks, index);
}

void PlaylistController::toggleLike() {
    m_isLiked = !m_isLiked;
    emit isLikedChanged();
}

void PlaylistController::syncPlayingIndicator() {
    m_tracks->setPlayingId(PlayerController::instance()->currentTrackId());
}
