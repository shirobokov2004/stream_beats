#pragma once

#include <QAbstractListModel>
#include <qqmlintegration.h>
#include "../types/Playlist.h"

class PlaylistModel : public QAbstractListModel {
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Provided by controllers")
    Q_PROPERTY(int count READ count NOTIFY countChanged)

public:
    enum Role {
        IdRole = Qt::UserRole + 1,
        TitleRole,
        DescriptionRole,
        CoverUrlRole
    };
    Q_ENUM(Role)

    explicit PlaylistModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    void setPlaylists(const QVector<Playlist> &playlists);
    Playlist playlistAt(int row) const;
    int count() const { return m_playlists.size(); }

signals:
    void countChanged();

private:
    QVector<Playlist> m_playlists;
};
