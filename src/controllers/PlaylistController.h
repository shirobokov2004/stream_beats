#pragma once

#include <QObject>
#include <qqmlintegration.h>
#include <QQmlEngine>
#include <QJSEngine>
#include "../models/TrackModel.h"
#include "PlayerController.h"

class PlaylistController : public QObject {
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(QString id READ id NOTIFY playlistChanged)
    Q_PROPERTY(QString title READ title NOTIFY playlistChanged)
    Q_PROPERTY(QString description READ description NOTIFY playlistChanged)
    Q_PROPERTY(QString ownerName READ ownerName NOTIFY playlistChanged)
    Q_PROPERTY(QString trackCountText READ trackCountText NOTIFY playlistChanged)
    Q_PROPERTY(QString durationText READ durationText NOTIFY playlistChanged)
    Q_PROPERTY(QString coverUrl READ coverUrl NOTIFY playlistChanged)
    Q_PROPERTY(bool isLiked READ isLiked NOTIFY isLikedChanged)
    Q_PROPERTY(TrackModel *tracks READ tracks CONSTANT)

public:
    explicit PlaylistController(QObject *parent = nullptr);

    static PlaylistController *create(QQmlEngine *, QJSEngine *);

    QString id() const { return m_id; }
    QString title() const { return m_title; }
    QString description() const { return m_description; }
    QString ownerName() const { return m_ownerName; }
    QString trackCountText() const;
    QString durationText() const;
    QString coverUrl() const { return m_coverUrl; }
    bool isLiked() const { return m_isLiked; }
    TrackModel *tracks() const { return m_tracks; }

    Q_INVOKABLE void load(const QString &id);
    Q_INVOKABLE void play();
    Q_INVOKABLE void playTrack(int index);
    Q_INVOKABLE void toggleLike();

signals:
    void playlistChanged();
    void isLikedChanged();

private:
    void syncPlayingIndicator();

    TrackModel *m_tracks;
    QString m_id;
    QString m_title;
    QString m_description;
    QString m_ownerName;
    QString m_coverUrl;
    int m_trackCount = 0;
    int m_totalDurationMs = 0;
    bool m_isLiked = false;
    QVector<Track> m_currentTracks;
};
