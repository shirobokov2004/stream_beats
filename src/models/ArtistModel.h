#pragma once

#include <QAbstractListModel>
#include <qqmlintegration.h>
#include "../types/Artist.h"

class ArtistModel : public QAbstractListModel {
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Provided by controllers")
    Q_PROPERTY(int count READ count NOTIFY countChanged)

public:
    enum Role {
        IdRole = Qt::UserRole + 1,
        NameRole,
        FollowersRole,
        ImageUrlRole
    };
    Q_ENUM(Role)

    explicit ArtistModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    void setArtists(const QVector<Artist> &artists);
    Artist artistAt(int row) const;
    int count() const { return m_artists.size(); }

signals:
    void countChanged();

private:
    QVector<Artist> m_artists;
};
