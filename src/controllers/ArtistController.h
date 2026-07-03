#pragma once

#include <QObject>
#include <qqmlintegration.h>
#include <QQmlEngine>
#include <QJSEngine>
#include "../models/TrackModel.h"
#include "../models/AlbumModel.h"
#include "PlayerController.h"

class ArtistController : public QObject {
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(QString id READ id NOTIFY artistChanged)
    Q_PROPERTY(QString name READ name NOTIFY artistChanged)
    Q_PROPERTY(QString followersText READ followersText NOTIFY artistChanged)
    Q_PROPERTY(QString imageUrl READ imageUrl NOTIFY artistChanged)
    Q_PROPERTY(bool isFollowed READ isFollowed NOTIFY isFollowedChanged)
    Q_PROPERTY(TrackModel *popular READ popular CONSTANT)
    Q_PROPERTY(AlbumModel *albums READ albums CONSTANT)

public:
    explicit ArtistController(QObject *parent = nullptr);

    static ArtistController *create(QQmlEngine *, QJSEngine *);

    QString id() const { return m_id; }
    QString name() const { return m_name; }
    QString followersText() const { return m_followersText; }
    QString imageUrl() const { return m_imageUrl; }
    bool isFollowed() const { return m_isFollowed; }
    TrackModel *popular() const { return m_popular; }
    AlbumModel *albums() const { return m_albums; }

    Q_INVOKABLE void load(const QString &id);
    Q_INVOKABLE void play();
    Q_INVOKABLE void playTrack(int index);
    Q_INVOKABLE void toggleFollow();

signals:
    void artistChanged();
    void isFollowedChanged();

private:
    void syncPlayingIndicator();

    TrackModel *m_popular;
    AlbumModel *m_albums;
    QString m_id;
    QString m_name;
    QString m_followersText;
    QString m_imageUrl;
    bool m_isFollowed = false;
    QVector<Track> m_currentPopular;
};
