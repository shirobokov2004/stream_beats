#include "AlbumModel.h"

AlbumModel::AlbumModel(QObject *parent) : QAbstractListModel(parent) {}

int AlbumModel::rowCount(const QModelIndex &parent) const {
    if (parent.isValid()) return 0;
    return m_albums.size();
}

QVariant AlbumModel::data(const QModelIndex &index, int role) const {
    if (!index.isValid() || index.row() < 0 || index.row() >= m_albums.size())
        return {};
    const Album &a = m_albums.at(index.row());
    switch (role) {
    case IdRole: return a.id;
    case TitleRole: return a.title;
    case ArtistNameRole: return a.artistName;
    case YearRole: return a.year;
    case CoverUrlRole: return a.coverUrl;
    default: return {};
    }
}

QHash<int, QByteArray> AlbumModel::roleNames() const {
    return {
        {IdRole, "id"},
        {TitleRole, "title"},
        {ArtistNameRole, "artistName"},
        {YearRole, "year"},
        {CoverUrlRole, "coverUrl"},
    };
}

void AlbumModel::setAlbums(const QVector<Album> &albums) {
    beginResetModel();
    m_albums = albums;
    endResetModel();
    emit countChanged();
}

Album AlbumModel::albumAt(int row) const {
    if (row < 0 || row >= m_albums.size()) return {};
    return m_albums.at(row);
}
