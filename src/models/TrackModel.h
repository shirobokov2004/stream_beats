#pragma once

#include <QAbstractListModel>
#include <qqmlintegration.h>
#include "../types/Track.h"

class TrackModel : public QAbstractListModel {
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Provided by controllers")
    Q_PROPERTY(int count READ count NOTIFY countChanged)

public:
    enum Role {
        IdRole = Qt::UserRole + 1,
        TitleRole,
        ArtistRole,
        AlbumRole,
        DurationTextRole,
        CoverUrlRole,
        IsPlayingRole
    };
    Q_ENUM(Role)

    explicit TrackModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    void setTracks(const QVector<Track> &tracks);
    Track trackAt(int row) const;
    int count() const { return m_tracks.size(); }

    void setPlayingId(const QString &id);
    QString playingId() const { return m_playingId; }

signals:
    void countChanged();

private:
    QVector<Track> m_tracks;
    QString m_playingId;
};
