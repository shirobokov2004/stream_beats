#pragma once

#include <QAbstractListModel>
#include <qqmlintegration.h>
#include "../types/Artist.h"

class AlbumModel : public QAbstractListModel {
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Provided by controllers")
    Q_PROPERTY(int count READ count NOTIFY countChanged)

public:
    enum Role {
        IdRole = Qt::UserRole + 1,
        TitleRole,
        ArtistNameRole,
        YearRole,
        CoverUrlRole
    };
    Q_ENUM(Role)

    explicit AlbumModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    void setAlbums(const QVector<Album> &albums);
    Album albumAt(int row) const;
    int count() const { return m_albums.size(); }

signals:
    void countChanged();

private:
    QVector<Album> m_albums;
};
