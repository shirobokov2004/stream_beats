#include "ArtistController.h"
#include "../mockdata/MockData.h"
#include "../util/Format.h"

ArtistController::ArtistController(QObject *parent)
    : QObject(parent)
    , m_popular(new TrackModel(this))
    , m_albums(new AlbumModel(this)) {
    connect(PlayerController::instance(), &PlayerController::trackChanged,
            this, &ArtistController::syncPlayingIndicator);
    load(QStringLiteral("ar-luna"));
}

ArtistController *ArtistController::create(QQmlEngine *, QJSEngine *) {
    return new ArtistController;
}

void ArtistController::load(const QString &id) {
    const Artist a = MockData::artistById(id);
    m_id = a.id;
    m_name = a.name;
    m_followersText = formatFollowers(a.followers);
    m_imageUrl = a.imageUrl;
    m_isFollowed = false;
    m_currentPopular = a.popular;
    m_popular->setTracks(m_currentPopular);
    m_albums->setAlbums(a.albums);
    syncPlayingIndicator();
    emit artistChanged();
    emit isFollowedChanged();
}

void ArtistController::play() {
    if (m_currentPopular.isEmpty()) return;
    PlayerController::instance()->playQueue(m_currentPopular, 0);
}

void ArtistController::playTrack(int index) {
    if (index < 0 || index >= m_currentPopular.size()) return;
    PlayerController::instance()->playQueue(m_currentPopular, index);
}

void ArtistController::toggleFollow() {
    m_isFollowed = !m_isFollowed;
    emit isFollowedChanged();
}

void ArtistController::syncPlayingIndicator() {
    m_popular->setPlayingId(PlayerController::instance()->currentTrackId());
}
