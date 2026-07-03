#pragma once

#include <QObject>
#include <qqmlintegration.h>
#include <QQmlEngine>
#include <QJSEngine>
#include "../models/GenreModel.h"
#include "../models/TrackModel.h"
#include "../models/PlaylistModel.h"
#include "../models/ArtistModel.h"
#include "../types/Track.h"

class SearchController : public QObject {
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(GenreModel *genres READ genres CONSTANT)
    Q_PROPERTY(QString searchText READ searchText WRITE setSearchText NOTIFY searchTextChanged)
    Q_PROPERTY(TrackModel *trackResults READ trackResults CONSTANT)
    Q_PROPERTY(PlaylistModel *playlistResults READ playlistResults CONSTANT)
    Q_PROPERTY(ArtistModel *artistResults READ artistResults CONSTANT)
    Q_PROPERTY(bool hasResults READ hasResults NOTIFY hasResultsChanged)

public:
    explicit SearchController(QObject *parent = nullptr);

    static SearchController *create(QQmlEngine *, QJSEngine *);

    GenreModel *genres() const { return m_genres; }
    QString searchText() const { return m_searchText; }
    void setSearchText(const QString &v);
    TrackModel *trackResults() const { return m_trackResults; }
    PlaylistModel *playlistResults() const { return m_playlistResults; }
    ArtistModel *artistResults() const { return m_artistResults; }
    bool hasResults() const { return m_hasResults; }

    Q_INVOKABLE void search(const QString &text);
    Q_INVOKABLE void playTrack(int index);

signals:
    void searchTextChanged();
    void hasResultsChanged();

private:
    GenreModel *m_genres;
    TrackModel *m_trackResults;
    PlaylistModel *m_playlistResults;
    ArtistModel *m_artistResults;
    QString m_searchText;
    bool m_hasResults = false;
    QVector<Track> m_currentTrackResults;
};
