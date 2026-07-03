#pragma once

#include <QObject>
#include <qqmlintegration.h>
#include <QQmlEngine>
#include <QJSEngine>
#include "../models/PlaylistModel.h"
#include "../models/AlbumModel.h"

class HomeController : public QObject {
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(QString greeting READ greeting NOTIFY greetingChanged)
    Q_PROPERTY(PlaylistModel *madeForYou READ madeForYou CONSTANT)
    Q_PROPERTY(AlbumModel *newReleases READ newReleases CONSTANT)
    Q_PROPERTY(PlaylistModel *quickTiles READ quickTiles CONSTANT)

public:
    explicit HomeController(QObject *parent = nullptr);

    static HomeController *create(QQmlEngine *, QJSEngine *);

    QString greeting() const { return m_greeting; }
    PlaylistModel *madeForYou() const { return m_madeForYou; }
    AlbumModel *newReleases() const { return m_newReleases; }
    PlaylistModel *quickTiles() const { return m_quickTiles; }

    Q_INVOKABLE void showAllMadeForYou();
    Q_INVOKABLE void showAllNewReleases();

signals:
    void greetingChanged();
    void openLibraryRequested();

private:
    QString m_greeting;
    PlaylistModel *m_madeForYou;
    AlbumModel *m_newReleases;
    PlaylistModel *m_quickTiles;
};
