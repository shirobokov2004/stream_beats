#include "HomeController.h"
#include "../mockdata/MockData.h"
#include <QTime>

HomeController::HomeController(QObject *parent)
    : QObject(parent)
    , m_madeForYou(new PlaylistModel(this))
    , m_newReleases(new AlbumModel(this))
    , m_quickTiles(new PlaylistModel(this)) {
    const int hour = QTime::currentTime().hour();
    if (hour < 12) m_greeting = QStringLiteral("Good morning");
    else if (hour < 18) m_greeting = QStringLiteral("Good afternoon");
    else m_greeting = QStringLiteral("Good evening");

    const auto playlists = MockData::playlists();
    m_madeForYou->setPlaylists(playlists);
    m_quickTiles->setPlaylists(playlists);
    m_newReleases->setAlbums(MockData::newReleases());
}

HomeController *HomeController::create(QQmlEngine *, QJSEngine *) {
    return new HomeController;
}

void HomeController::showAllMadeForYou() { emit openLibraryRequested(); }
void HomeController::showAllNewReleases() { emit openLibraryRequested(); }
